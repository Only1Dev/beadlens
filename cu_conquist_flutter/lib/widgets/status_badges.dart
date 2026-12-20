import 'package:cu_conquist_client/cu_conquist_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../core/app_theme.dart';

extension DefectCategoryUi on DefectCategory {
  String get label {
    switch (this) {
      case DefectCategory.crack:
        return 'Surface Crack';
      case DefectCategory.surfacePorosity:
        return 'Surface Porosity';
      case DefectCategory.undercut:
        return 'Undercut';
      case DefectCategory.spatter:
        return 'Spatter';
      case DefectCategory.slagInclusion:
        return 'Slag / Inclusion';
      case DefectCategory.overlap:
        return 'Overlap / Cold Lap';
      case DefectCategory.noVisibleDefect:
        return 'No Visible Defect';
      case DefectCategory.unclassified:
        return 'Surface Anomaly';
    }
  }
}

extension SeverityLevelUi on SeverityLevel {
  String get label {
    switch (this) {
      case SeverityLevel.none:
        return 'NONE';
      case SeverityLevel.low:
        return 'LOW';
      case SeverityLevel.medium:
        return 'MEDIUM';
      case SeverityLevel.high:
        return 'HIGH';
    }
  }

  Color get color {
    switch (this) {
      case SeverityLevel.none:
        return BeadLensTheme.passGreen;
      case SeverityLevel.low:
        return BeadLensTheme.infoBlue;
      case SeverityLevel.medium:
        return BeadLensTheme.arcAmber;
      case SeverityLevel.high:
        return BeadLensTheme.failRed;
    }
  }
}

extension InspectionStatusUi on InspectionStatus {
  String get label {
    switch (this) {
      case InspectionStatus.uploading:
        return 'UPLOADING';
      case InspectionStatus.analyzing:
        return 'ANALYZING';
      case InspectionStatus.needsReview:
        return 'NEEDS REVIEW';
      case InspectionStatus.pass:
        return 'PASS';
      case InspectionStatus.fail:
        return 'FAIL';
    }
  }

  Color get color {
    switch (this) {
      case InspectionStatus.pass:
        return BeadLensTheme.passGreen;
      case InspectionStatus.fail:
        return BeadLensTheme.failRed;
      case InspectionStatus.needsReview:
      case InspectionStatus.uploading:
      case InspectionStatus.analyzing:
        return BeadLensTheme.arcAmber;
    }
  }
}

class StatusPill extends StatelessWidget {
  const StatusPill({
    super.key,
    required this.label,
    required this.color,
    this.compact = false,
  });

  final String label;
  final Color color;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 7 : 9,
        vertical: compact ? 3 : 4,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withValues(alpha: 0.45)),
      ),
      child: Text(
        label,
        style: BeadLensTheme.mono(
          size: compact ? 10 : 11,
          weight: FontWeight.w700,
          color: color,
        ),
      ),
    );
  }
}

class ModalityScopeBanner extends StatelessWidget {
  const ModalityScopeBanner({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 12,
        vertical: compact ? 8 : 10,
      ),
      decoration: BoxDecoration(
        color: BeadLensTheme.infoBlue.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: BeadLensTheme.infoBlue.withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.visibility_outlined,
            size: 16,
            color: BeadLensTheme.infoBlue,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'Visual Surface Screening (RGB) — checks visible surface flaws only. Internal defects require RT/UT inspection.',
              style: TextStyle(
                fontSize: compact ? 11 : 12,
                color: BeadLensTheme.textMuted,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
