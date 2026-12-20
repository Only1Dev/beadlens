import 'package:cu_conquist_client/cu_conquist_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../core/app_theme.dart';
import 'status_badges.dart';

/// Displays an inspection image with normalized (0..1) defect bounding boxes
/// and optional tap-to-pin coordinate selection.
class BoundingBoxOverlay extends StatelessWidget {
  const BoundingBoxOverlay({
    super.key,
    required this.imageUrl,
    required this.findings,
    this.pinMode = false,
    this.selectedFindingId,
    this.onTapNormalized,
    this.onSelectFinding,
  });

  final String? imageUrl;
  final List<DefectFinding> findings;
  final bool pinMode;
  final int? selectedFindingId;
  final void Function(double normX, double normY)? onTapNormalized;
  final void Function(DefectFinding finding)? onSelectFinding;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: AspectRatio(
        aspectRatio: 4 / 3,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final height = constraints.maxHeight;

            return GestureDetector(
              onTapUp: pinMode && onTapNormalized != null
                  ? (details) {
                      final nx = (details.localPosition.dx / width).clamp(
                        0.05,
                        0.9,
                      );
                      final ny = (details.localPosition.dy / height).clamp(
                        0.05,
                        0.9,
                      );
                      onTapNormalized!(nx, ny);
                    }
                  : null,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Container(
                    color: BeadLensTheme.surfaceElevated,
                    child: imageUrl != null
                        ? Image.network(
                            imageUrl!,
                            fit: BoxFit.cover,
                            loadingBuilder: (_, child, progress) =>
                                progress == null
                                ? child
                                : const Center(
                                    child: CircularProgressIndicator(),
                                  ),
                            errorBuilder: (_, _, _) => const Center(
                              child: Icon(
                                Icons.broken_image_outlined,
                                size: 40,
                                color: BeadLensTheme.textMuted,
                              ),
                            ),
                          )
                        : const Center(
                            child: Icon(
                              Icons.image_not_supported_outlined,
                              size: 40,
                              color: BeadLensTheme.textMuted,
                            ),
                          ),
                  ),
                  for (final f in findings)
                    Positioned(
                      left: f.boxX * width,
                      top: f.boxY * height,
                      width: (f.boxWidth * width).clamp(24.0, width),
                      height: (f.boxHeight * height).clamp(24.0, height),
                      child: GestureDetector(
                        onTap: () => onSelectFinding?.call(f),
                        child: Container(
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: f.severity.color,
                              width: selectedFindingId == f.id ? 2.8 : 2.0,
                            ),
                            color: f.severity.color.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Align(
                            alignment: Alignment.topLeft,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 5,
                                vertical: 2,
                              ),
                              color: f.severity.color,
                              child: Text(
                                _boxLabel(f),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: BeadLensTheme.mono(
                                  size: 9,
                                  weight: FontWeight.w700,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  if (pinMode)
                    Positioned(
                      bottom: 10,
                      left: 12,
                      right: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.78),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: BeadLensTheme.arcAmber),
                        ),
                        child: Text(
                          'TAP ANYWHERE ON THE WELD TO PIN A DEFECT',
                          textAlign: TextAlign.center,
                          style: BeadLensTheme.mono(
                            size: 10,
                            color: BeadLensTheme.arcAmber,
                            weight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  String _boxLabel(DefectFinding f) {
    final conf = f.confidence != null
        ? ' ${(f.confidence! * 100).toStringAsFixed(0)}%'
        : '';
    return '${f.category.label}$conf';
  }
}
