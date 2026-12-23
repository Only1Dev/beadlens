import 'package:cu_conquist_client/cu_conquist_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../core/app_theme.dart';
import '../../widgets/bounding_box_overlay.dart';
import '../../widgets/status_badges.dart';

/// Side-by-side comparison of two weld inspections (e.g. before vs. after rework).
class CompareInspectionsScreen extends StatefulWidget {
  const CompareInspectionsScreen({super.key, required this.inspections});

  final List<InspectionDetail> inspections;

  @override
  State<CompareInspectionsScreen> createState() =>
      _CompareInspectionsScreenState();
}

class _CompareInspectionsScreenState extends State<CompareInspectionsScreen> {
  late int _beforeId;
  late int _afterId;

  @override
  void initState() {
    super.initState();
    _afterId = widget.inspections.first.inspection.id!;
    _beforeId = widget.inspections.length > 1
        ? widget.inspections[1].inspection.id!
        : _afterId;
  }

  InspectionDetail _byId(int id) {
    return widget.inspections.firstWhere(
      (d) => d.inspection.id == id,
      orElse: () => widget.inspections.first,
    );
  }

  static double _areaPct(List<DefectFinding> findings) {
    return (findings.fold<double>(
              0.0,
              (sum, f) => sum + f.boxWidth * f.boxHeight,
            ) *
            100.0)
        .clamp(0.0, 100.0);
  }

  @override
  Widget build(BuildContext context) {
    final before = _byId(_beforeId);
    final after = _byId(_afterId);
    final delta = after.findings.length - before.findings.length;
    final areaDelta = _areaPct(after.findings) - _areaPct(before.findings);
    final isDesktop =
        MediaQuery.of(context).size.width >= BeadLensTheme.desktopBreakpoint;

    return Scaffold(
      appBar: AppBar(title: const Text('BEFORE / AFTER COMPARE')),
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          isDesktop ? 32 : 16,
          12,
          isDesktop ? 32 : 16,
          32,
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1120),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: BeadLensTheme.surface,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: BeadLensTheme.border),
                    boxShadow: BeadLensTheme.cardShadow,
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: DropdownButtonFormField<int>(
                              initialValue: _beforeId,
                              isExpanded: true,
                              decoration: const InputDecoration(
                                labelText: 'Before (Baseline)',
                              ),
                              items: widget.inspections
                                  .map(
                                    (d) => DropdownMenuItem(
                                      value: d.inspection.id!,
                                      child: Text(
                                        d.inspection.weldTag,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  )
                                  .toList(),
                              onChanged: (v) {
                                if (v != null) setState(() => _beforeId = v);
                              },
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: DropdownButtonFormField<int>(
                              initialValue: _afterId,
                              isExpanded: true,
                              decoration: const InputDecoration(
                                labelText: 'After (Re-check)',
                              ),
                              items: widget.inspections
                                  .map(
                                    (d) => DropdownMenuItem(
                                      value: d.inspection.id!,
                                      child: Text(
                                        d.inspection.weldTag,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  )
                                  .toList(),
                              onChanged: (v) {
                                if (v != null) setState(() => _afterId = v);
                              },
                            ),
                          ),
                        ],
                      ),
                      const Divider(height: 24),
                      Wrap(
                        spacing: 12,
                        runSpacing: 8,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        alignment: WrapAlignment.spaceBetween,
                        children: [
                          StatusPill(
                            label: delta == 0
                                ? 'FINDINGS: NO CHANGE (${after.findings.length})'
                                : delta < 0
                                ? 'FINDINGS: $delta FEWER'
                                : 'FINDINGS: +$delta MORE',
                            color: delta <= 0
                                ? BeadLensTheme.passGreen
                                : BeadLensTheme.failRed,
                          ),
                          StatusPill(
                            label:
                                'AREA Δ: ${areaDelta >= 0 ? '+' : ''}${areaDelta.toStringAsFixed(1)}%',
                            color: areaDelta <= 0
                                ? BeadLensTheme.passGreen
                                : BeadLensTheme.failRed,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                if (isDesktop)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: _CompareCard(title: 'BEFORE', detail: before),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _CompareCard(title: 'AFTER', detail: after),
                      ),
                    ],
                  )
                else ...[
                  _CompareCard(title: 'BEFORE', detail: before),
                  const SizedBox(height: 14),
                  _CompareCard(title: 'AFTER', detail: after),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CompareCard extends StatelessWidget {
  const _CompareCard({required this.title, required this.detail});

  final String title;
  final InspectionDetail detail;

  @override
  Widget build(BuildContext context) {
    final ins = detail.inspection;
    final areaPct =
        (detail.findings.fold<double>(
                  0.0,
                  (sum, f) => sum + f.boxWidth * f.boxHeight,
                ) *
                100.0)
            .clamp(0.0, 100.0);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: BeadLensTheme.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: BeadLensTheme.border),
        boxShadow: BeadLensTheme.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                '$title · ${ins.weldTag}',
                style: BeadLensTheme.mono(size: 13, weight: FontWeight.w700),
              ),
              const Spacer(),
              StatusPill(
                label: ins.status.label,
                color: ins.status.color,
                compact: true,
              ),
            ],
          ),
          const SizedBox(height: 12),
          BoundingBoxOverlay(
            imageUrl: detail.signedImageUrl,
            findings: detail.findings,
            imageWidth: ins.imageWidth,
            imageHeight: ins.imageHeight,
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              StatusPill(
                label: 'SEV: ${ins.overallSeverity.label}',
                color: ins.overallSeverity.color,
                compact: true,
              ),
              StatusPill(
                label: '${detail.findings.length} FINDING(S)',
                color: BeadLensTheme.infoBlue,
                compact: true,
              ),
              StatusPill(
                label: '${areaPct.toStringAsFixed(1)}% AREA',
                color: areaPct >= 15
                    ? BeadLensTheme.failRed
                    : BeadLensTheme.textMuted,
                compact: true,
              ),
              if (ins.tiltDegrees != null)
                StatusPill(
                  label: 'TILT ${ins.tiltDegrees!.toStringAsFixed(0)}°',
                  color: BeadLensTheme.textMuted,
                  compact: true,
                ),
            ],
          ),
        ],
      ),
    );
  }
}
