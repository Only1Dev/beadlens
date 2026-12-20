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

  @override
  Widget build(BuildContext context) {
    final before = _byId(_beforeId);
    final after = _byId(_afterId);
    final delta = after.findings.length - before.findings.length;

    return Scaffold(
      appBar: AppBar(title: const Text('BEFORE / AFTER COMPARE')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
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
                  const SizedBox(width: 12),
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
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: BeadLensTheme.surface,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: BeadLensTheme.border),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Finding Count Delta',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                StatusPill(
                  label: delta == 0
                      ? 'NO CHANGE (${after.findings.length})'
                      : delta < 0
                      ? '$delta FEWER DEFECTS'
                      : '+$delta MORE DEFECTS',
                  color: delta <= 0
                      ? BeadLensTheme.passGreen
                      : BeadLensTheme.failRed,
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          _CompareCard(title: 'BEFORE', detail: before),
          const SizedBox(height: 14),
          _CompareCard(title: 'AFTER', detail: after),
        ],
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
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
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
            const SizedBox(height: 10),
            BoundingBoxOverlay(
              imageUrl: detail.signedImageUrl,
              findings: detail.findings,
              imageWidth: ins.imageWidth,
              imageHeight: ins.imageHeight,
            ),
            const SizedBox(height: 10),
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
      ),
    );
  }
}
