import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Result of running [DefectAnalyzer] on an uploaded RGB weld image.
class AnalysisOutcome {
  AnalysisOutcome({
    required this.source,
    required this.modelVersion,
    required this.findings,
  });

  final String source;
  final String? modelVersion;
  final List<DefectFinding> findings;
}

/// Pluggable surface-defect analyzer.
///
/// Uses a hosted Roboflow surface-weld model when `roboflowApiKey` is set in
/// Serverpod secrets (`config/passwords.yaml` or Serverpod Cloud secrets).
/// When no key is configured or the inference call fails, it cleanly returns
/// `manual_review_fallback` without fabricating detections or confidence.
class DefectAnalyzer {
  DefectAnalyzer._();

  static const String _defaultModelId =
      'welding-defect-detection-cthpv-sxmzl/1';

  static Future<AnalysisOutcome> analyze(
    Session session, {
    required int inspectionId,
    required String imagePath,
    required int imageWidth,
    required int imageHeight,
  }) async {
    final apiKey = session.passwords['roboflowApiKey']?.trim();
    if (apiKey == null || apiKey.isEmpty) {
      return AnalysisOutcome(
        source: 'manual_review_fallback',
        modelVersion: null,
        findings: const [],
      );
    }

    final modelId =
        session.passwords['roboflowModelId']?.trim().isNotEmpty == true
        ? session.passwords['roboflowModelId']!.trim()
        : _defaultModelId;

    try {
      final byteData = await session.storage.retrieveFile(
        storageId: 'private',
        path: imagePath,
      );

      final bytes = byteData.buffer.asUint8List(
        byteData.offsetInBytes,
        byteData.lengthInBytes,
      );
      final encoded = base64Encode(bytes);
      final uri = Uri.parse(
        'https://detect.roboflow.com/$modelId?api_key=$apiKey&confidence=25',
      );

      final response = await http
          .post(
            uri,
            headers: {'Content-Type': 'application/x-www-form-urlencoded'},
            body: encoded,
          )
          .timeout(const Duration(seconds: 15));

      if (response.statusCode != 200) {
        session.log(
          'DefectAnalyzer HTTP ${response.statusCode} from Roboflow',
          level: LogLevel.warning,
        );
        return AnalysisOutcome(
          source: 'manual_review_fallback',
          modelVersion: null,
          findings: const [],
        );
      }

      final decoded = jsonDecode(response.body) as Map<String, dynamic>;
      final imgMeta = decoded['image'] as Map<String, dynamic>?;
      final imgW =
          (imgMeta?['width'] as num?)?.toDouble() ??
          (imageWidth > 0 ? imageWidth.toDouble() : 1.0);
      final imgH =
          (imgMeta?['height'] as num?)?.toDouble() ??
          (imageHeight > 0 ? imageHeight.toDouble() : 1.0);

      final rawPredictions =
          (decoded['predictions'] as List<dynamic>?) ?? const [];

      final findings = <DefectFinding>[];
      for (final item in rawPredictions) {
        if (item is! Map<String, dynamic>) continue;
        final rawClass = (item['class'] as String?) ?? 'unclassified';
        final category = _mapCategory(rawClass);
        if (category == DefectCategory.noVisibleDefect) {
          continue;
        }

        final cx = (item['x'] as num?)?.toDouble() ?? 0.0;
        final cy = (item['y'] as num?)?.toDouble() ?? 0.0;
        final pw = (item['width'] as num?)?.toDouble() ?? 0.0;
        final ph = (item['height'] as num?)?.toDouble() ?? 0.0;
        final conf = (item['confidence'] as num?)?.toDouble();

        final normW = (pw / imgW).clamp(0.02, 1.0);
        final normH = (ph / imgH).clamp(0.02, 1.0);
        final normX = ((cx - pw / 2.0) / imgW).clamp(0.0, 1.0 - normW);
        final normY = ((cy - ph / 2.0) / imgH).clamp(0.0, 1.0 - normH);

        findings.add(
          DefectFinding(
            inspectionId: inspectionId,
            category: category,
            severity: _defaultSeverity(category, conf),
            confidence: conf,
            boxX: normX,
            boxY: normY,
            boxWidth: normW,
            boxHeight: normH,
            source: 'model',
            confirmed: false,
            note: 'Model label: $rawClass',
          ),
        );
      }

      return AnalysisOutcome(
        source: 'roboflow_hosted',
        modelVersion: modelId,
        findings: findings,
      );
    } catch (e, st) {
      session.log(
        'DefectAnalyzer failed, falling back to manual review: $e',
        level: LogLevel.warning,
        stackTrace: st,
      );
      return AnalysisOutcome(
        source: 'manual_review_fallback',
        modelVersion: null,
        findings: const [],
      );
    }
  }

  static DefectCategory _mapCategory(String raw) {
    final normalized = raw.trim().toLowerCase().replaceAll(' ', '_');
    if (normalized.contains('crack') || normalized == 'sc') {
      return DefectCategory.crack;
    }
    if (normalized.contains('poros') ||
        normalized.contains('hole') ||
        normalized.contains('pore')) {
      return DefectCategory.surfacePorosity;
    }
    if (normalized.contains('undercut') || normalized == 'uc') {
      return DefectCategory.undercut;
    }
    if (normalized.contains('spatter') || normalized == 'sr') {
      return DefectCategory.spatter;
    }
    if (normalized.contains('slag') || normalized == 'io') {
      return DefectCategory.slagInclusion;
    }
    if (normalized.contains('overlap') ||
        normalized == 'col' ||
        normalized.contains('cold_lap') ||
        normalized == 'lof') {
      return DefectCategory.overlap;
    }
    if (normalized.contains('bad')) {
      return DefectCategory.unclassified;
    }
    if (normalized.contains('good') ||
        normalized.contains('no_defect') ||
        normalized == 'welding_line' ||
        normalized == 'welding') {
      return DefectCategory.noVisibleDefect;
    }
    return DefectCategory.unclassified;
  }

  static SeverityLevel _defaultSeverity(
    DefectCategory category,
    double? confidence,
  ) {
    switch (category) {
      case DefectCategory.crack:
        return SeverityLevel.high;
      case DefectCategory.surfacePorosity:
      case DefectCategory.undercut:
      case DefectCategory.slagInclusion:
      case DefectCategory.overlap:
        return (confidence != null && confidence >= 0.75)
            ? SeverityLevel.high
            : SeverityLevel.medium;
      case DefectCategory.spatter:
        return SeverityLevel.low;
      case DefectCategory.unclassified:
        return (confidence != null && confidence >= 0.70)
            ? SeverityLevel.medium
            : SeverityLevel.low;
      case DefectCategory.noVisibleDefect:
        return SeverityLevel.none;
    }
  }

  /// Computes the highest severity among a list of [DefectFinding]s.
  static SeverityLevel computeOverallSeverity(List<DefectFinding> findings) {
    if (findings.isEmpty) return SeverityLevel.none;
    var highest = SeverityLevel.none;
    for (final f in findings) {
      if (f.severity.index > highest.index) {
        highest = f.severity;
      }
    }
    return highest;
  }
}
