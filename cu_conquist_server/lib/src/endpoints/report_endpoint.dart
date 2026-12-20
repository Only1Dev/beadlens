import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth_helper.dart';

/// Computes workshop quality metrics and structured shareable reports.
class ReportEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Returns aggregated quality-control statistics for the caller's workshop.
  Future<WorkshopSummary> getWorkshopSummary(Session session) async {
    final profile = await requireInspectorProfile(session);
    final inspections = await Inspection.db.find(
      session,
      where: (t) => t.workshopId.equals(profile.workshopId),
      orderBy: (t) => t.createdAt.desc(),
    );

    var passCount = 0;
    var reviewCount = 0;
    var failCount = 0;
    final categoryCounts = <String, int>{};

    for (final item in inspections) {
      switch (item.status) {
        case InspectionStatus.pass:
          passCount++;
        case InspectionStatus.fail:
          failCount++;
        case InspectionStatus.needsReview:
        case InspectionStatus.uploading:
        case InspectionStatus.analyzing:
          reviewCount++;
      }

      final findings = await DefectFinding.db.find(
        session,
        where: (t) => t.inspectionId.equals(item.id!),
      );
      for (final f in findings) {
        final key = f.category.name;
        categoryCounts[key] = (categoryCounts[key] ?? 0) + 1;
      }
    }

    final recent = <InspectionDetail>[];
    for (final item in inspections.take(5)) {
      final findings = await DefectFinding.db.find(
        session,
        where: (t) => t.inspectionId.equals(item.id!),
      );
      final inspector = await InspectorProfile.db.findById(
        session,
        item.inspectorId,
      );
      String? signedUrl;
      if (item.imagePath != 'pending') {
        try {
          signedUrl = (await session.storage.temporaryDownloadUrl(
            storageId: 'private',
            path: item.imagePath,
          )).toString();
        } catch (_) {}
      }
      recent.add(
        InspectionDetail(
          inspection: item,
          findings: findings,
          signedImageUrl: signedUrl,
          inspectorName: inspector?.displayName ?? 'Inspector',
        ),
      );
    }

    return WorkshopSummary(
      totalCount: inspections.length,
      passCount: passCount,
      reviewCount: reviewCount,
      failCount: failCount,
      categoryCounts: categoryCounts,
      recentInspections: recent,
    );
  }

  /// Generates a clean plain-text inspection report for sharing or archiving.
  Future<ReportPayload> getReportPayload(
    Session session,
    int inspectionId,
  ) async {
    final profile = await requireInspectorProfile(session);
    final inspection = await Inspection.db.findById(session, inspectionId);
    if (inspection == null || inspection.workshopId != profile.workshopId) {
      throw InspectionException(
        message: 'Inspection not found in your workshop.',
        code: 'not_found',
      );
    }

    final workshop = await Workshop.db.findById(session, profile.workshopId);
    final inspector = await InspectorProfile.db.findById(
      session,
      inspection.inspectorId,
    );
    final findings = await DefectFinding.db.find(
      session,
      where: (t) => t.inspectionId.equals(inspectionId),
      orderBy: (t) => t.createdAt,
    );

    final buf = StringBuffer()
      ..writeln('BEADLENS — VISUAL WELD SCREENING REPORT')
      ..writeln('========================================')
      ..writeln('Weld Tag      : ${inspection.weldTag}')
      ..writeln('Workshop      : ${workshop?.name ?? 'Workshop'}')
      ..writeln('Inspector     : ${inspector?.displayName ?? 'Inspector'}')
      ..writeln('Material      : ${inspection.material ?? 'Not specified'}')
      ..writeln('Modality      : Visual Surface Screening (RGB)')
      ..writeln('Verdict       : ${inspection.status.name.toUpperCase()}')
      ..writeln(
        'Severity      : ${inspection.overallSeverity.name.toUpperCase()}',
      )
      ..writeln(
        'Analysis Mode : ${inspection.analysisSource}'
        '${inspection.modelVersion != null ? ' (${inspection.modelVersion})' : ''}',
      )
      ..writeln('Captured (UTC): ${inspection.createdAt.toIso8601String()}');

    if (inspection.tiltDegrees != null ||
        inspection.stabilityScore != null ||
        inspection.lightingScore != null) {
      buf.writeln(
        'Capture Telemetry: '
        'Tilt ${inspection.tiltDegrees?.toStringAsFixed(1) ?? '-'} deg | '
        'Stability ${inspection.stabilityScore?.toStringAsFixed(0) ?? '-'}% | '
        'Lighting ${inspection.lightingScore?.toStringAsFixed(0) ?? '-'}%',
      );
    }

    buf.writeln('');
    buf.writeln('FINDINGS (${findings.length}):');
    if (findings.isEmpty) {
      buf.writeln('- No surface defect boxes recorded.');
    } else {
      for (var i = 0; i < findings.length; i++) {
        final f = findings[i];
        final confStr = f.confidence != null
            ? ' | conf ${(f.confidence! * 100).toStringAsFixed(0)}%'
            : '';
        final statusStr = f.confirmed ? 'confirmed' : 'unconfirmed';
        buf.writeln(
          '${i + 1}. ${f.category.name} [${f.severity.name}]$confStr ($statusStr)'
          '${f.note != null ? ' — ${f.note}' : ''}',
        );
      }
    }

    if (inspection.notes != null && inspection.notes!.isNotEmpty) {
      buf
        ..writeln('')
        ..writeln('INSPECTOR NOTES:')
        ..writeln(inspection.notes);
    }

    buf
      ..writeln('')
      ..writeln(
        'SCOPE NOTICE: RGB camera screening checks visible surface features only. '
        'Internal defects (subsurface porosity, lack of penetration) require RT/UT inspection.',
      );

    return ReportPayload(
      inspectionId: inspectionId,
      weldTag: inspection.weldTag,
      plainTextReport: buf.toString(),
      generatedAt: DateTime.now().toUtc(),
    );
  }
}
