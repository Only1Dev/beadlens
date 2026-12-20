import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth_helper.dart';
import '../services/defect_analyzer.dart';

/// Manages human-in-the-loop defect bounding boxes on an inspection.
class DefectEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Adds a manual defect bounding box drawn/tapped by the inspector.
  Future<DefectFinding> addManualFinding(
    Session session,
    int inspectionId,
    DefectCategory category,
    SeverityLevel severity,
    double boxX,
    double boxY,
    double boxWidth,
    double boxHeight, {
    String? note,
  }) async {
    final profile = await requireInspectorProfile(session);
    final inspection = await Inspection.db.findById(session, inspectionId);
    if (inspection == null || inspection.workshopId != profile.workshopId) {
      throw InspectionException(
        message: 'Inspection not found in your workshop.',
        code: 'not_found',
      );
    }

    final clampedW = boxWidth.clamp(0.04, 1.0);
    final clampedH = boxHeight.clamp(0.04, 1.0);
    final clampedX = boxX.clamp(0.0, 1.0 - clampedW);
    final clampedY = boxY.clamp(0.0, 1.0 - clampedH);

    final created = await DefectFinding.db.insertRow(
      session,
      DefectFinding(
        inspectionId: inspectionId,
        category: category,
        severity: severity,
        confidence: null,
        boxX: clampedX,
        boxY: clampedY,
        boxWidth: clampedW,
        boxHeight: clampedH,
        source: 'inspector',
        confirmed: true,
        note: note?.trim().isEmpty == true ? null : note?.trim(),
      ),
    );

    await _recalculateSeverity(session, inspection);
    return created;
  }

  /// Confirms or edits an existing AI or manual defect finding.
  Future<DefectFinding> updateFinding(
    Session session,
    int findingId, {
    bool? confirmed,
    DefectCategory? category,
    SeverityLevel? severity,
    String? note,
  }) async {
    final profile = await requireInspectorProfile(session);
    final finding = await DefectFinding.db.findById(session, findingId);
    if (finding == null) {
      throw InspectionException(
        message: 'Defect finding not found.',
        code: 'not_found',
      );
    }

    final inspection = await Inspection.db.findById(
      session,
      finding.inspectionId,
    );
    if (inspection == null || inspection.workshopId != profile.workshopId) {
      throw InspectionException(
        message: 'Defect finding does not belong to your workshop.',
        code: 'forbidden',
      );
    }

    final updated = await DefectFinding.db.updateRow(
      session,
      finding.copyWith(
        confirmed: confirmed ?? finding.confirmed,
        category: category ?? finding.category,
        severity: severity ?? finding.severity,
        note: note != null
            ? (note.trim().isEmpty ? null : note.trim())
            : finding.note,
      ),
    );

    await _recalculateSeverity(session, inspection);
    return updated;
  }

  /// Removes a defect finding (e.g., rejecting a false positive from the model).
  Future<void> deleteFinding(Session session, int findingId) async {
    final profile = await requireInspectorProfile(session);
    final finding = await DefectFinding.db.findById(session, findingId);
    if (finding == null) return;

    final inspection = await Inspection.db.findById(
      session,
      finding.inspectionId,
    );
    if (inspection == null || inspection.workshopId != profile.workshopId) {
      throw InspectionException(
        message: 'Defect finding does not belong to your workshop.',
        code: 'forbidden',
      );
    }

    await DefectFinding.db.deleteRow(session, finding);
    await _recalculateSeverity(session, inspection);
  }

  Future<void> _recalculateSeverity(
    Session session,
    Inspection inspection,
  ) async {
    final remaining = await DefectFinding.db.find(
      session,
      where: (t) => t.inspectionId.equals(inspection.id!),
    );
    final severity = DefectAnalyzer.computeOverallSeverity(remaining);
    await Inspection.db.updateRow(
      session,
      inspection.copyWith(overallSeverity: severity),
    );
    await session.messages.postMessage(
      'workshop_${inspection.workshopId}',
      WorkshopEvent(inspectionId: inspection.id!, eventType: 'finding_changed'),
    );
  }
}
