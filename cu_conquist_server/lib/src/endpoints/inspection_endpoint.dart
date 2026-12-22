import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth_helper.dart';
import '../services/defect_analyzer.dart';

/// Handles private weld image uploads, screening, and workshop ledger queries.
class InspectionEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  static String workshopChannel(int workshopId) => 'workshop_$workshopId';

  /// Streams live inspection change events for the caller's workshop.
  Stream<WorkshopEvent> watchWorkshopUpdates(Session session) async* {
    final profile = await requireInspectorProfile(session);
    final stream = session.messages.createStream<WorkshopEvent>(
      workshopChannel(profile.workshopId!),
    );
    await for (final event in stream) {
      yield event;
    }
  }

  /// Step 1 of signed upload: creates an [Inspection] row and returns a
  /// server-derived private storage upload description.
  Future<UploadSession> createUploadSession(
    Session session,
    String weldTag, {
    String? material,
    double? tiltDegrees,
    double? stabilityScore,
    double? lightingScore,
  }) async {
    final profile = await requireInspectorProfile(session);
    final cleanTag = weldTag.trim();
    if (cleanTag.isEmpty || cleanTag.length > 50) {
      throw InspectionException(
        message: 'Weld tag must be between 1 and 50 characters.',
        code: 'invalid_weld_tag',
      );
    }

    final placeholder = await Inspection.db.insertRow(
      session,
      Inspection(
        workshopId: profile.workshopId!,
        inspectorId: profile.id!,
        weldTag: cleanTag,
        material: material?.trim().isEmpty == true ? null : material?.trim(),
        modality: InspectionModality.visualRgb,
        imagePath: 'pending',
        tiltDegrees: tiltDegrees,
        stabilityScore: stabilityScore,
        lightingScore: lightingScore,
        overallSeverity: SeverityLevel.none,
        status: InspectionStatus.uploading,
        analysisSource: 'manual_review_fallback',
      ),
    );

    final inspectionId = placeholder.id!;
    final trustedPath =
        'workshops/${profile.workshopId!}/inspections/$inspectionId/capture.jpg';

    await Inspection.db.updateRow(
      session,
      placeholder.copyWith(imagePath: trustedPath),
    );

    final uploadDescription = await session.storage.createUploadDescription(
      storageId: 'private',
      path: trustedPath,
    );
    if (uploadDescription.isEmpty) {
      throw InspectionException(
        message: 'Could not initialize private image storage upload.',
        code: 'upload_init_failed',
      );
    }

    return UploadSession(
      inspectionId: inspectionId,
      uploadDescription: uploadDescription,
    );
  }

  /// Step 2 of signed upload: verifies storage bytes, runs [DefectAnalyzer],
  /// persists findings, and returns the hydrated [InspectionDetail].
  Future<InspectionDetail> completeUploadAndAnalyze(
    Session session,
    int inspectionId,
    int imageWidth,
    int imageHeight,
  ) async {
    final profile = await requireInspectorProfile(session);
    final inspection = await _requireOwnedInspection(
      session,
      inspectionId,
      profile.workshopId!,
    );

    final verified = await session.storage.verifyUpload(
      storageId: 'private',
      path: inspection.imagePath,
    );
    if (!verified) {
      throw InspectionException(
        message: 'Uploaded image could not be verified in storage.',
        code: 'upload_verify_failed',
      );
    }

    await Inspection.db.updateRow(
      session,
      inspection.copyWith(
        status: InspectionStatus.analyzing,
        imageWidth: imageWidth,
        imageHeight: imageHeight,
      ),
    );

    final outcome = await DefectAnalyzer.analyze(
      session,
      inspectionId: inspectionId,
      imagePath: inspection.imagePath,
      imageWidth: imageWidth,
      imageHeight: imageHeight,
    );

    final savedFindings = <DefectFinding>[];
    for (final finding in outcome.findings) {
      savedFindings.add(await DefectFinding.db.insertRow(session, finding));
    }

    final severity = DefectAnalyzer.computeOverallSeverity(savedFindings);
    final updated = await Inspection.db.updateRow(
      session,
      inspection.copyWith(
        imageWidth: imageWidth,
        imageHeight: imageHeight,
        overallSeverity: severity,
        status: InspectionStatus.needsReview,
        analysisSource: outcome.source,
        modelVersion: outcome.modelVersion,
        notes: outcome.triageNote ?? inspection.notes,
      ),
    );

    final detail = await _hydrateDetail(
      session,
      updated,
      findingsOverride: savedFindings,
    );
    await session.messages.postMessage(
      workshopChannel(profile.workshopId!),
      WorkshopEvent(inspectionId: inspectionId, eventType: 'created'),
    );
    return detail;
  }

  /// Lists inspections belonging to the caller's workshop, newest first.
  Future<List<InspectionDetail>> listInspections(
    Session session, {
    InspectionStatus? statusFilter,
    int limit = 30,
    int offset = 0,
  }) async {
    final profile = await requireInspectorProfile(session);
    final safeLimit = limit.clamp(1, 100);
    final safeOffset = offset < 0 ? 0 : offset;

    final rows = await Inspection.db.find(
      session,
      where: (t) {
        final ws = t.workshopId.equals(profile.workshopId!);
        if (statusFilter != null) {
          return ws & t.status.equals(statusFilter);
        }
        return ws;
      },
      orderBy: (t) => t.createdAt.desc(),
      limit: safeLimit,
      offset: safeOffset,
    );

    final results = <InspectionDetail>[];
    for (final row in rows) {
      results.add(await _hydrateDetail(session, row));
    }
    return results;
  }

  /// Returns full inspection detail and a fresh signed image URL.
  Future<InspectionDetail> getInspectionDetail(
    Session session,
    int inspectionId,
  ) async {
    final profile = await requireInspectorProfile(session);
    final inspection = await _requireOwnedInspection(
      session,
      inspectionId,
      profile.workshopId!,
    );
    return _hydrateDetail(session, inspection);
  }

  /// Records the inspector's Pass / Needs Review / Fail decision.
  Future<InspectionDetail> reviewInspection(
    Session session,
    int inspectionId,
    InspectionStatus status,
    SeverityLevel overallSeverity, {
    String? notes,
  }) async {
    final profile = await requireInspectorProfile(session);
    final inspection = await _requireOwnedInspection(
      session,
      inspectionId,
      profile.workshopId!,
    );

    if (status == InspectionStatus.uploading ||
        status == InspectionStatus.analyzing) {
      throw InspectionException(
        message:
            'Choose Pass, Needs Review, or Fail for the inspection verdict.',
        code: 'invalid_verdict',
      );
    }

    final updated = await Inspection.db.updateRow(
      session,
      inspection.copyWith(
        status: status,
        overallSeverity: overallSeverity,
        notes: notes?.trim().isEmpty == true ? null : notes?.trim(),
        reviewedAt: DateTime.now().toUtc(),
      ),
    );
    await session.messages.postMessage(
      workshopChannel(profile.workshopId!),
      WorkshopEvent(inspectionId: inspectionId, eventType: 'reviewed'),
    );
    return _hydrateDetail(session, updated);
  }

  /// Deletes an inspection (creator or workshop lead only).
  Future<void> deleteInspection(Session session, int inspectionId) async {
    final profile = await requireInspectorProfile(session);
    final inspection = await _requireOwnedInspection(
      session,
      inspectionId,
      profile.workshopId!,
    );

    if (inspection.inspectorId != profile.id &&
        profile.role != InspectorRole.lead) {
      throw InspectionException(
        message: 'Only the creator or a workshop lead can delete this record.',
        code: 'forbidden',
      );
    }

    if (inspection.imagePath != 'pending') {
      try {
        await session.storage.deleteFile(
          storageId: 'private',
          path: inspection.imagePath,
        );
      } catch (_) {}
    }

    await Inspection.db.deleteRow(session, inspection);
    await session.messages.postMessage(
      workshopChannel(profile.workshopId!),
      WorkshopEvent(inspectionId: inspectionId, eventType: 'deleted'),
    );
  }

  Future<Inspection> _requireOwnedInspection(
    Session session,
    int inspectionId,
    int workshopId,
  ) async {
    final inspection = await Inspection.db.findById(session, inspectionId);
    if (inspection == null || inspection.workshopId != workshopId) {
      throw InspectionException(
        message: 'Inspection not found in your workshop.',
        code: 'not_found',
      );
    }
    return inspection;
  }

  Future<InspectionDetail> _hydrateDetail(
    Session session,
    Inspection inspection, {
    List<DefectFinding>? findingsOverride,
  }) async {
    final findings =
        findingsOverride ??
        await DefectFinding.db.find(
          session,
          where: (t) => t.inspectionId.equals(inspection.id!),
          orderBy: (t) => t.createdAt,
        );

    final inspector = await InspectorProfile.db.findById(
      session,
      inspection.inspectorId,
    );

    String? signedUrl;
    if (inspection.imagePath != 'pending') {
      try {
        final uri = await session.storage.temporaryDownloadUrl(
          storageId: 'private',
          path: inspection.imagePath,
        );
        signedUrl = uri.toString();
      } catch (_) {
        signedUrl = null;
      }
    }

    return InspectionDetail(
      inspection: inspection,
      findings: findings,
      signedImageUrl: signedUrl,
      inspectorName: inspector?.displayName ?? 'Inspector',
    );
  }
}
