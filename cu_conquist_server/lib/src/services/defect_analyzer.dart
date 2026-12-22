import 'dart:convert';
import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:image/image.dart' as img;
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Result of running [DefectAnalyzer] on an uploaded RGB weld image.
class AnalysisOutcome {
  AnalysisOutcome({
    required this.source,
    required this.modelVersion,
    required this.findings,
    this.triageNote,
  });

  final String source;
  final String? modelVersion;
  final List<DefectFinding> findings;
  final String? triageNote;
}

/// 2-stage hybrid surface-defect analyzer:
/// 1) Spatial detector via Roboflow (`roboflowApiKey`, `roboflowModelId`) with
///    2nd-pass center macro crop for wide-angle shots.
/// 2) Multimodal verification & triage via Gemini (`geminiApiKey`, `geminiModel`),
///    identifying specific surface flaws and writing an inspector summary.
///
/// Falls back cleanly to `manual_review_fallback` if neither key is set.
class DefectAnalyzer {
  DefectAnalyzer._();

  static const String _defaultModelId =
      'welding-defect-detection-cthpv-sxmzl/1';
  static const String _defaultGeminiModel = 'gemini-3-flash-preview';

  static Future<AnalysisOutcome> analyze(
    Session session, {
    required int inspectionId,
    required String imagePath,
    required int imageWidth,
    required int imageHeight,
  }) async {
    final rfKey = session.passwords['roboflowApiKey']?.trim();
    final geminiKey = session.passwords['geminiApiKey']?.trim();
    final hasRoboflow = rfKey != null && rfKey.isNotEmpty;
    final hasGemini = geminiKey != null && geminiKey.isNotEmpty;

    if (!hasRoboflow && !hasGemini) {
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
    final geminiModel =
        session.passwords['geminiModel']?.trim().isNotEmpty == true
        ? session.passwords['geminiModel']!.trim()
        : _defaultGeminiModel;

    try {
      final byteData = await session.storage.retrieveFile(
        storageId: 'private',
        path: imagePath,
      );

      final bytes = byteData.buffer.asUint8List(
        byteData.offsetInBytes,
        byteData.lengthInBytes,
      );

      var stage1Findings = <DefectFinding>[];
      var roboflowOk = false;

      if (hasRoboflow) {
        final pass1 = await _runRoboflowPass(
          session,
          inspectionId: inspectionId,
          bytes: bytes,
          modelId: modelId,
          apiKey: rfKey,
          fallbackWidth: imageWidth,
          fallbackHeight: imageHeight,
        );

        if (pass1 != null) {
          roboflowOk = true;
          if (pass1.isNotEmpty) {
            stage1Findings = pass1;
          } else {
            // Pass 2: center 55% macro crop for wide-angle phone captures.
            final macro = await _runCenterMacroCrop(
              session,
              inspectionId: inspectionId,
              bytes: bytes,
              modelId: modelId,
              apiKey: rfKey,
            );
            if (macro != null && macro.isNotEmpty) {
              stage1Findings = macro;
            }
          }
        }
      }

      if (hasGemini) {
        final geminiResult = await _runGeminiTriage(
          session,
          inspectionId: inspectionId,
          bytes: bytes,
          geminiKey: geminiKey,
          geminiModel: geminiModel,
          stage1Findings: stage1Findings,
        );

        if (geminiResult != null) {
          final combined = <DefectFinding>[...stage1Findings];
          final hasOnlyGeneric =
              stage1Findings.isEmpty ||
              stage1Findings.every(
                (f) => f.category == DefectCategory.unclassified,
              );
          if (hasOnlyGeneric) {
            combined.addAll(geminiResult.findings);
          }

          return AnalysisOutcome(
            source: roboflowOk ? 'hybrid_roboflow_gemini' : 'gemini_vision',
            modelVersion: roboflowOk ? '$modelId + $geminiModel' : geminiModel,
            findings: combined,
            triageNote: geminiResult.summary,
          );
        }
      }

      if (roboflowOk) {
        return AnalysisOutcome(
          source: 'roboflow_hosted',
          modelVersion: modelId,
          findings: stage1Findings,
        );
      }

      return AnalysisOutcome(
        source: 'manual_review_fallback',
        modelVersion: null,
        findings: const [],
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

  static Future<List<DefectFinding>?> _runCenterMacroCrop(
    Session session, {
    required int inspectionId,
    required Uint8List bytes,
    required String modelId,
    required String apiKey,
  }) async {
    final decoded = img.decodeImage(bytes);
    if (decoded == null || decoded.width < 100 || decoded.height < 100) {
      return null;
    }

    const cropFrac = 0.55;
    const offsetFrac = (1.0 - cropFrac) / 2.0;
    final cropX = (decoded.width * offsetFrac).round();
    final cropY = (decoded.height * offsetFrac).round();
    final cropW = (decoded.width * cropFrac).round();
    final cropH = (decoded.height * cropFrac).round();

    final cropped = img.copyCrop(
      decoded,
      x: cropX,
      y: cropY,
      width: cropW,
      height: cropH,
    );
    final croppedBytes = Uint8List.fromList(
      img.encodeJpg(cropped, quality: 85),
    );

    return _runRoboflowPass(
      session,
      inspectionId: inspectionId,
      bytes: croppedBytes,
      modelId: modelId,
      apiKey: apiKey,
      fallbackWidth: cropW,
      fallbackHeight: cropH,
      offsetX: offsetFrac,
      offsetY: offsetFrac,
      scaleX: cropFrac,
      scaleY: cropFrac,
      cropNoteSuffix: ' (center macro crop)',
    );
  }

  static Future<List<DefectFinding>?> _runRoboflowPass(
    Session session, {
    required int inspectionId,
    required Uint8List bytes,
    required String modelId,
    required String apiKey,
    required int fallbackWidth,
    required int fallbackHeight,
    double offsetX = 0.0,
    double offsetY = 0.0,
    double scaleX = 1.0,
    double scaleY = 1.0,
    String cropNoteSuffix = '',
  }) async {
    final encoded = base64Encode(bytes);
    final uri = Uri.parse(
      'https://detect.roboflow.com/$modelId?api_key=$apiKey&confidence=20',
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
      return null;
    }

    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    final imgMeta = decoded['image'] as Map<String, dynamic>?;
    final imgW =
        (imgMeta?['width'] as num?)?.toDouble() ??
        (fallbackWidth > 0 ? fallbackWidth.toDouble() : 1.0);
    final imgH =
        (imgMeta?['height'] as num?)?.toDouble() ??
        (fallbackHeight > 0 ? fallbackHeight.toDouble() : 1.0);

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

      final localW = (pw / imgW).clamp(0.02, 1.0);
      final localH = (ph / imgH).clamp(0.02, 1.0);
      final localX = ((cx - pw / 2.0) / imgW).clamp(0.0, 1.0 - localW);
      final localY = ((cy - ph / 2.0) / imgH).clamp(0.0, 1.0 - localH);

      final normW = (localW * scaleX).clamp(0.02, 1.0);
      final normH = (localH * scaleY).clamp(0.02, 1.0);
      final normX = (offsetX + localX * scaleX).clamp(0.0, 1.0 - normW);
      final normY = (offsetY + localY * scaleY).clamp(0.0, 1.0 - normH);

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
          note: 'Model label: $rawClass$cropNoteSuffix',
        ),
      );
    }
    return findings;
  }

  static Future<_GeminiTriageResult?> _runGeminiTriage(
    Session session, {
    required int inspectionId,
    required Uint8List bytes,
    required String geminiKey,
    required String geminiModel,
    required List<DefectFinding> stage1Findings,
  }) async {
    try {
      final stage1Summary = stage1Findings.isEmpty
          ? 'Stage-1 object detector returned 0 detections.'
          : 'Stage-1 detector found ${stage1Findings.length} region(s): '
                '${stage1Findings.map((f) => f.note ?? f.category.name).join(', ')}.';

      final prompt =
          '''
You are assisting a welding visual-inspection tool (RGB surface screening only).
$stage1Summary

Inspect ONLY visible surface features of the weld bead in this RGB photo.
Do NOT claim internal/subsurface defects (like lack of penetration or internal porosity).
Return strict JSON with this exact schema:
{
  "summary": "1-2 concise sentences describing visible weld surface condition and rework advice if needed.",
  "findings": [
    {
      "category": "crack|surfacePorosity|undercut|spatter|slagInclusion|overlap",
      "severity": "low|medium|high",
      "box_2d": [ymin, xmin, ymax, xmax],
      "note": "short reason"
    }
  ]
}
Rules:
- box_2d coordinates must be integers 0..1000 normalized to the image.
- If the weld looks visually clean on the surface, return "findings": [].
- Inspect BOTH the weld bead itself AND the surrounding base metal.
- For widespread spatter, cover all distinct spatter clusters (both on the bead and on the plate) using tight regional boxes, up to 12 boxes total.
''';

      final uri = Uri.parse(
        'https://generativelanguage.googleapis.com/v1beta/models/$geminiModel:generateContent',
      );
      final body = jsonEncode({
        'contents': [
          {
            'parts': [
              {'text': prompt},
              {
                'inlineData': {
                  'mimeType': 'image/jpeg',
                  'data': base64Encode(bytes),
                },
              },
            ],
          },
        ],
        'generationConfig': {
          'temperature': 0.1,
          'responseMimeType': 'application/json',
        },
      });

      final response = await http
          .post(
            uri,
            headers: {
              'Content-Type': 'application/json',
              'x-goog-api-key': geminiKey,
            },
            body: body,
          )
          .timeout(const Duration(seconds: 20));

      if (response.statusCode != 200) {
        session.log(
          'Gemini triage HTTP ${response.statusCode}: ${response.body}',
          level: LogLevel.warning,
        );
        return null;
      }

      final payload = jsonDecode(response.body) as Map<String, dynamic>;
      final candidates = payload['candidates'] as List<dynamic>?;
      final first = candidates?.firstOrNull as Map<String, dynamic>?;
      final content = first?['content'] as Map<String, dynamic>?;
      final parts = content?['parts'] as List<dynamic>?;
      final text =
          (parts?.firstOrNull as Map<String, dynamic>?)?['text'] as String?;
      if (text == null || text.trim().isEmpty) return null;

      final parsed = jsonDecode(text) as Map<String, dynamic>;
      final summary = (parsed['summary'] as String?)?.trim();
      final rawList = (parsed['findings'] as List<dynamic>?) ?? const [];

      final findings = <DefectFinding>[];
      for (final item in rawList.take(12)) {
        if (item is! Map<String, dynamic>) continue;
        final catStr = (item['category'] as String?) ?? 'unclassified';
        final category = _mapCategory(catStr);
        if (category == DefectCategory.noVisibleDefect) continue;

        final sevStr = ((item['severity'] as String?) ?? 'medium')
            .toLowerCase();
        final severity = switch (sevStr) {
          'high' => SeverityLevel.high,
          'low' => SeverityLevel.low,
          _ => SeverityLevel.medium,
        };

        final box = item['box_2d'] as List<dynamic>?;
        if (box == null || box.length != 4) continue;
        final ymin = ((box[0] as num).toDouble() / 1000.0).clamp(0.0, 0.96);
        final xmin = ((box[1] as num).toDouble() / 1000.0).clamp(0.0, 0.96);
        final ymax = ((box[2] as num).toDouble() / 1000.0).clamp(
          ymin + 0.04,
          1.0,
        );
        final xmax = ((box[3] as num).toDouble() / 1000.0).clamp(
          xmin + 0.04,
          1.0,
        );

        final note = (item['note'] as String?)?.trim();
        findings.add(
          DefectFinding(
            inspectionId: inspectionId,
            category: category,
            severity: severity,
            confidence: null,
            boxX: xmin,
            boxY: ymin,
            boxWidth: xmax - xmin,
            boxHeight: ymax - ymin,
            source: 'gemini_vision',
            confirmed: false,
            note: note?.isNotEmpty == true ? note : 'Gemini surface triage',
          ),
        );
      }

      return _GeminiTriageResult(
        summary: summary?.isNotEmpty == true
            ? 'AI Triage (Gemini): $summary'
            : null,
        findings: findings,
      );
    } catch (e, st) {
      session.log(
        'Gemini triage skipped: $e',
        level: LogLevel.warning,
        stackTrace: st,
      );
      return null;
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

class _GeminiTriageResult {
  _GeminiTriageResult({required this.summary, required this.findings});

  final String? summary;
  final List<DefectFinding> findings;
}
