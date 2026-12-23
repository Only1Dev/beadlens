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
      where: (t) => t.workshopId.equals(profile.workshopId!),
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

    final workshop = await Workshop.db.findById(session, profile.workshopId!);
    final inspector = await InspectorProfile.db.findById(
      session,
      inspection.inspectorId,
    );
    final findings = await DefectFinding.db.find(
      session,
      where: (t) => t.inspectionId.equals(inspectionId),
      orderBy: (t) => t.createdAt,
    );

    final workshopName = workshop?.name ?? 'Workshop';
    final inspectorName = inspector?.displayName ?? 'Inspector';
    final materialText = inspection.material ?? 'Unspecified Alloy';
    final dateText = inspection.createdAt
        .toUtc()
        .toIso8601String()
        .replaceFirst('T', ' ')
        .split('.')
        .first;
    final verdictPhrase = switch (inspection.status) {
      InspectionStatus.pass => 'PASSED visual surface screening',
      InspectionStatus.fail =>
        'FAILED visual surface screening and requires rework',
      _ => 'is PENDING FURTHER REVIEW',
    };

    final areaPct =
        (findings.fold<double>(
                  0.0,
                  (sum, f) => sum + (f.boxWidth * f.boxHeight),
                ) *
                100.0)
            .clamp(0.0, 100.0);

    final buf = StringBuffer()
      ..writeln('BEADLENS — VISUAL WELD SCREENING REPORT')
      ..writeln('Joint ${inspection.weldTag} ($materialText) | $workshopName')
      ..writeln('Inspected by $inspectorName on $dateText UTC')
      ..writeln('')
      ..writeln('1. EXECUTIVE SUMMARY & NDT IMPACT')
      ..writeln(
        'Weld joint ${inspection.weldTag} $verdictPhrase with an overall '
        'surface severity rating of ${inspection.overallSeverity.name.toUpperCase()}. '
        'A total of ${findings.length} surface observation(s) covering '
        '${areaPct.toStringAsFixed(1)}% of the inspected frame were logged using '
        '${_describeAnalysisMode(inspection)}. ${_ndtImpactSummary(findings)}',
      );

    if (inspection.tiltDegrees != null ||
        inspection.stabilityScore != null ||
        inspection.lightingScore != null) {
      final parts = <String>[];
      if (inspection.tiltDegrees != null) {
        parts.add('camera tilt ${inspection.tiltDegrees!.toStringAsFixed(1)}°');
      }
      if (inspection.stabilityScore != null) {
        parts.add(
          'hand stability ${inspection.stabilityScore!.toStringAsFixed(0)}%',
        );
      }
      if (inspection.lightingScore != null) {
        parts.add(
          'surface lighting ${inspection.lightingScore!.toStringAsFixed(0)}%',
        );
      }
      buf
        ..writeln('')
        ..writeln('2. CAPTURE QUALITY TELEMETRY')
        ..writeln(
          'Guided sensor telemetry recorded ${parts.join(', ')} at the time of capture.',
        );
    }

    buf
      ..writeln('')
      ..writeln('3. SURFACE FINDINGS (${findings.length})');
    if (findings.isEmpty) {
      buf.writeln(
        'No visible surface defect regions were marked on the weld bead or adjacent base metal.',
      );
    } else {
      for (var i = 0; i < findings.length; i++) {
        final f = findings[i];
        final catLabel = _prettyCategory(f.category);
        final confStr = f.confidence != null
            ? ' (${(f.confidence! * 100).toStringAsFixed(0)}% detector confidence)'
            : '';
        final confirmStr = f.confirmed
            ? 'verified by inspector'
            : 'awaiting inspector confirmation';
        final noteStr = f.note != null ? ' — ${f.note}' : '';
        buf.writeln(
          '• ${i + 1}. $catLabel [${f.severity.name.toUpperCase()} severity]$confStr, '
          '$confirmStr$noteStr.',
        );
      }
    }

    if (inspection.notes != null && inspection.notes!.isNotEmpty) {
      buf
        ..writeln('')
        ..writeln('4. ASSESSMENT & REWORK NOTES')
        ..writeln(inspection.notes!.trim());
    }

    buf
      ..writeln('')
      ..writeln('5. TECHNICAL SCOPE & LIMITATIONS')
      ..writeln(
        'This report reflects visual surface screening from RGB photography only. '
        'It does not evaluate internal or subsurface discontinuities (such as lack of '
        'penetration or subsurface porosity), which require radiographic (RT) or '
        'ultrasonic (UT) non-destructive testing.',
      );

    return ReportPayload(
      inspectionId: inspectionId,
      weldTag: inspection.weldTag,
      plainTextReport: buf.toString().trimRight(),
      generatedAt: DateTime.now().toUtc(),
    );
  }

  static String _prettyCategory(DefectCategory c) {
    return switch (c) {
      DefectCategory.crack => 'Surface Crack',
      DefectCategory.surfacePorosity => 'Surface Porosity',
      DefectCategory.undercut => 'Undercut',
      DefectCategory.spatter => 'Weld Spatter',
      DefectCategory.slagInclusion => 'Slag / Surface Inclusion',
      DefectCategory.overlap => 'Overlap / Cold Lap',
      DefectCategory.noVisibleDefect => 'No Visible Defect',
      DefectCategory.unclassified => 'Surface Anomaly',
    };
  }

  static String _describeAnalysisMode(Inspection ins) {
    return switch (ins.analysisSource) {
      'hybrid_roboflow_gemini' ||
      'roboflow_hosted' ||
      'gemini_vision' => 'BeadLens automated surface screening',
      _ => 'manual inspector visual annotation',
    };
  }

  static String _ndtImpactSummary(List<DefectFinding> findings) {
    if (findings.isEmpty) {
      return 'NDT Impact: Visual surface baseline clear; internal soundness still requires RT/UT where specified.';
    }
    final cats = findings.map((f) => f.category).toSet();
    if (cats.contains(DefectCategory.crack)) {
      return 'NDT Impact: High structural risk due to surface cracking; grind out, re-weld, and perform Dye Penetrant (PT) follow-up.';
    }
    if (cats.contains(DefectCategory.undercut) ||
        cats.contains(DefectCategory.overlap) ||
        cats.contains(DefectCategory.surfacePorosity) ||
        cats.contains(DefectCategory.slagInclusion)) {
      return 'NDT Impact: Moderate integrity risk affecting effective throat and fatigue life; dress weld and re-inspect.';
    }
    if (cats.contains(DefectCategory.spatter)) {
      return 'NDT Impact: Low structural risk (surface spatter); wire-brush or chip clean prior to coating.';
    }
    return 'NDT Impact: Flagged surface anomaly requires inspector verification.';
  }
}
