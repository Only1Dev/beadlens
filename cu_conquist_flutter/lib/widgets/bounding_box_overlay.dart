import 'dart:math' as math;

import 'package:cu_conquist_client/cu_conquist_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../core/app_theme.dart';
import 'status_badges.dart';

/// Displays an inspection image with pixel-accurate normalized (0..1) defect
/// bounding boxes, pinch-to-zoom, and optional tap-to-pin coordinate selection.
class BoundingBoxOverlay extends StatelessWidget {
  const BoundingBoxOverlay({
    super.key,
    required this.imageUrl,
    required this.findings,
    this.imageWidth,
    this.imageHeight,
    this.pinMode = false,
    this.selectedFindingId,
    this.onTapNormalized,
    this.onSelectFinding,
  });

  final String? imageUrl;
  final List<DefectFinding> findings;
  final int? imageWidth;
  final int? imageHeight;
  final bool pinMode;
  final int? selectedFindingId;
  final void Function(double normX, double normY)? onTapNormalized;
  final void Function(DefectFinding finding)? onSelectFinding;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Container(
        color: BeadLensTheme.surfaceElevated,
        child: AspectRatio(
          aspectRatio: 4 / 3,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final boxW = constraints.maxWidth;
              final boxH = constraints.maxHeight;
              final imgRect = _computeContainedRect(boxW, boxH);

              return Stack(
                fit: StackFit.expand,
                children: [
                  InteractiveViewer(
                    minScale: 1.0,
                    maxScale: 4.0,
                    panEnabled: !pinMode,
                    child: GestureDetector(
                      onTapUp: pinMode && onTapNormalized != null
                          ? (details) {
                              final relX =
                                  (details.localPosition.dx - imgRect.left) /
                                  imgRect.width;
                              final relY =
                                  (details.localPosition.dy - imgRect.top) /
                                  imgRect.height;
                              onTapNormalized!(
                                relX.clamp(0.05, 0.95),
                                relY.clamp(0.05, 0.95),
                              );
                            }
                          : null,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          Positioned.fromRect(
                            rect: imgRect,
                            child: imageUrl != null
                                ? Image.network(
                                    imageUrl!,
                                    fit: BoxFit.fill,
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
                              left: imgRect.left + f.boxX * imgRect.width,
                              top: imgRect.top + f.boxY * imgRect.height,
                              width: (f.boxWidth * imgRect.width).clamp(
                                22.0,
                                imgRect.width,
                              ),
                              height: (f.boxHeight * imgRect.height).clamp(
                                22.0,
                                imgRect.height,
                              ),
                              child: GestureDetector(
                                onTap: () => onSelectFinding?.call(f),
                                child: Container(
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: f.severity.color,
                                      width: selectedFindingId == f.id
                                          ? 2.8
                                          : 2.0,
                                    ),
                                    color: f.severity.color.withValues(
                                      alpha: 0.14,
                                    ),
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
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                        ],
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
              );
            },
          ),
        ),
      ),
    );
  }

  Rect _computeContainedRect(double containerW, double containerH) {
    final iw = (imageWidth != null && imageWidth! > 0)
        ? imageWidth!.toDouble()
        : containerW;
    final ih = (imageHeight != null && imageHeight! > 0)
        ? imageHeight!.toDouble()
        : containerH;
    final scale = math.min(containerW / iw, containerH / ih);
    final renderW = iw * scale;
    final renderH = ih * scale;
    final left = (containerW - renderW) / 2;
    final top = (containerH - renderH) / 2;
    return Rect.fromLTWH(left, top, renderW, renderH);
  }

  String _boxLabel(DefectFinding f) {
    final shortName = switch (f.category) {
      DefectCategory.crack => 'CRACK',
      DefectCategory.surfacePorosity => 'POROSITY',
      DefectCategory.undercut => 'UNDERCUT',
      DefectCategory.spatter => 'SPATTER',
      DefectCategory.slagInclusion => 'SLAG',
      DefectCategory.overlap => 'OVERLAP',
      DefectCategory.noVisibleDefect => 'CLEAN',
      DefectCategory.unclassified => 'ANOMALY',
    };
    final conf = f.confidence != null
        ? ' ${(f.confidence! * 100).toStringAsFixed(0)}%'
        : '';
    return '$shortName$conf';
  }
}
