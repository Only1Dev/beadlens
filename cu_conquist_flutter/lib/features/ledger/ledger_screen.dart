import 'package:cu_conquist_client/cu_conquist_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/app_theme.dart';
import '../../providers/inspection_provider.dart';
import '../../widgets/status_badges.dart';
import '../inspection/compare_inspections_screen.dart';

/// Shared workshop inspection feed with KPI header, search, and status filters.
class LedgerScreen extends ConsumerStatefulWidget {
  const LedgerScreen({
    super.key,
    required this.workshop,
    required this.onStartCapture,
    required this.onOpenDetail,
  });

  final WorkshopContext workshop;
  final VoidCallback onStartCapture;
  final void Function(InspectionDetail detail) onOpenDetail;

  @override
  ConsumerState<LedgerScreen> createState() => _LedgerScreenState();
}

class _LedgerScreenState extends ConsumerState<LedgerScreen> {
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final activeFilter = ref.watch(statusFilterProvider);
    final inspectionsAsync = ref.watch(inspectionsProvider);
    final summaryAsync = ref.watch(workshopSummaryProvider);
    final loadedList = inspectionsAsync.value ?? const <InspectionDetail>[];

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.workshop.workshop.name.toUpperCase()),
            Text(
              'JOIN CODE ${widget.workshop.workshop.joinCode} · ${widget.workshop.profile.displayName}',
              style: BeadLensTheme.mono(
                size: 11,
                color: BeadLensTheme.textMuted,
              ),
            ),
          ],
        ),
        actions: [
          if (loadedList.length >= 2)
            IconButton(
              tooltip: 'Compare before & after',
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) =>
                        CompareInspectionsScreen(inspections: loadedList),
                  ),
                );
              },
              icon: const Icon(Icons.compare_rounded),
            ),
          IconButton(
            tooltip: 'Refresh ledger',
            onPressed: () {
              ref.invalidate(inspectionsProvider);
              ref.invalidate(workshopSummaryProvider);
            },
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(workshopSummaryProvider);
          await ref.read(inspectionsProvider.notifier).refresh();
        },
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            const ModalityScopeBanner(compact: true),
            const SizedBox(height: 12),
            summaryAsync.when(
              loading: () => const SizedBox(
                height: 76,
                child: Center(child: LinearProgressIndicator()),
              ),
              error: (_, _) => const SizedBox.shrink(),
              data: (summary) => _KpiStrip(summary: summary),
            ),
            const SizedBox(height: 12),
            TextField(
              onChanged: (v) => setState(() => _searchQuery = v.trim()),
              decoration: const InputDecoration(
                hintText: 'Search by Weld Tag or Material...',
                prefixIcon: Icon(Icons.search_rounded, size: 20),
                isDense: true,
              ),
            ),
            const SizedBox(height: 12),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _FilterChip(
                    label: 'All',
                    selected: activeFilter == null,
                    onTap: () =>
                        ref.read(statusFilterProvider.notifier).setFilter(null),
                  ),
                  const SizedBox(width: 8),
                  _FilterChip(
                    label: 'Needs Review',
                    selected: activeFilter == InspectionStatus.needsReview,
                    onTap: () => ref
                        .read(statusFilterProvider.notifier)
                        .setFilter(InspectionStatus.needsReview),
                  ),
                  const SizedBox(width: 8),
                  _FilterChip(
                    label: 'Fail',
                    selected: activeFilter == InspectionStatus.fail,
                    onTap: () => ref
                        .read(statusFilterProvider.notifier)
                        .setFilter(InspectionStatus.fail),
                  ),
                  const SizedBox(width: 8),
                  _FilterChip(
                    label: 'Pass',
                    selected: activeFilter == InspectionStatus.pass,
                    onTap: () => ref
                        .read(statusFilterProvider.notifier)
                        .setFilter(InspectionStatus.pass),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            inspectionsAsync.when(
              loading: () => const Padding(
                padding: EdgeInsets.symmetric(vertical: 48),
                child: Center(child: CircularProgressIndicator()),
              ),
              error: (err, _) => Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      const Icon(
                        Icons.error_outline_rounded,
                        color: BeadLensTheme.failRed,
                        size: 36,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Could not load inspections: $err',
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: BeadLensTheme.textMuted),
                      ),
                      const SizedBox(height: 12),
                      OutlinedButton(
                        onPressed: () =>
                            ref.read(inspectionsProvider.notifier).refresh(),
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                ),
              ),
              data: (items) {
                final query = _searchQuery.toLowerCase();
                final filtered = query.isEmpty
                    ? items
                    : items.where((d) {
                        final tag = d.inspection.weldTag.toLowerCase();
                        final mat = (d.inspection.material ?? '').toLowerCase();
                        return tag.contains(query) || mat.contains(query);
                      }).toList();

                if (filtered.isEmpty) {
                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        children: [
                          const Icon(
                            Icons.camera_enhance_outlined,
                            size: 42,
                            color: BeadLensTheme.arcAmber,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            items.isEmpty
                                ? 'No weld inspections yet'
                                : 'No matching welds',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            items.isEmpty
                                ? 'Use the guided camera or photo upload to inspect your first weld bead.'
                                : 'Try clearing the search filter.',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: BeadLensTheme.textMuted,
                              fontSize: 13,
                            ),
                          ),
                          if (items.isEmpty) ...[
                            const SizedBox(height: 16),
                            ElevatedButton.icon(
                              onPressed: widget.onStartCapture,
                              icon: const Icon(
                                Icons.center_focus_strong_rounded,
                              ),
                              label: const Text('Inspect First Weld'),
                            ),
                          ],
                        ],
                      ),
                    ),
                  );
                }

                return Column(
                  children: [
                    for (final detail in filtered) ...[
                      _InspectionCard(
                        detail: detail,
                        onTap: () => widget.onOpenDetail(detail),
                      ),
                      const SizedBox(height: 10),
                    ],
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _KpiStrip extends StatelessWidget {
  const _KpiStrip({required this.summary});

  final WorkshopSummary summary;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _KpiTile(
            label: 'TOTAL',
            value: '${summary.totalCount}',
            color: BeadLensTheme.textPrimary,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _KpiTile(
            label: 'REVIEW',
            value: '${summary.reviewCount}',
            color: BeadLensTheme.arcAmber,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _KpiTile(
            label: 'FAIL',
            value: '${summary.failCount}',
            color: BeadLensTheme.failRed,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _KpiTile(
            label: 'PASS',
            value: '${summary.passCount}',
            color: BeadLensTheme.passGreen,
          ),
        ),
      ],
    );
  }
}

class _KpiTile extends StatelessWidget {
  const _KpiTile({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
      decoration: BoxDecoration(
        color: BeadLensTheme.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: BeadLensTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: BeadLensTheme.mono(
              size: 10,
              color: BeadLensTheme.textMuted,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: BeadLensTheme.mono(
              size: 20,
              weight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
      selectedColor: BeadLensTheme.arcAmber.withValues(alpha: 0.2),
      labelStyle: TextStyle(
        color: selected ? BeadLensTheme.arcAmber : BeadLensTheme.textMuted,
        fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
        fontSize: 12,
      ),
      side: BorderSide(
        color: selected ? BeadLensTheme.arcAmber : BeadLensTheme.border,
      ),
      backgroundColor: BeadLensTheme.surface,
    );
  }
}

class _InspectionCard extends StatelessWidget {
  const _InspectionCard({required this.detail, required this.onTap});

  final InspectionDetail detail;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ins = detail.inspection;
    final tiltText = ins.tiltDegrees != null
        ? '${ins.tiltDegrees!.toStringAsFixed(0)}° tilt'
        : 'Upload';
    final timestamp = _formatTimestamp(ins.createdAt);
    final findingSummary = _summarizeFindings(detail.findings);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  width: 72,
                  height: 72,
                  color: BeadLensTheme.surfaceElevated,
                  child: detail.signedImageUrl != null
                      ? Image.network(
                          detail.signedImageUrl!,
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) => const Icon(
                            Icons.broken_image_outlined,
                            color: BeadLensTheme.textMuted,
                          ),
                        )
                      : const Icon(
                          Icons.image_outlined,
                          color: BeadLensTheme.textMuted,
                        ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            ins.weldTag,
                            style: BeadLensTheme.mono(
                              size: 15,
                              weight: FontWeight.w700,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        StatusPill(
                          label: ins.status.label,
                          color: ins.status.color,
                          compact: true,
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        StatusPill(
                          label: 'SEV: ${ins.overallSeverity.label}',
                          color: ins.overallSeverity.color,
                          compact: true,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            findingSummary,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 12,
                              color: BeadLensTheme.textMuted,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${detail.inspectorName} · $tiltText · $timestamp',
                      style: const TextStyle(
                        fontSize: 11,
                        color: BeadLensTheme.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right_rounded,
                color: BeadLensTheme.textMuted,
              ),
            ],
          ),
        ),
      ),
    );
  }

  static String _formatTimestamp(DateTime dt) {
    final local = dt.toLocal();
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    final m = months[local.month - 1];
    final hh = local.hour.toString().padLeft(2, '0');
    final mm = local.minute.toString().padLeft(2, '0');
    return '$m ${local.day} · $hh:$mm';
  }

  static String _summarizeFindings(List<DefectFinding> findings) {
    if (findings.isEmpty) return 'No surface defects';
    final counts = <DefectCategory, int>{};
    for (final f in findings) {
      counts[f.category] = (counts[f.category] ?? 0) + 1;
    }
    return counts.entries
        .take(2)
        .map((e) => '${e.key.label} ×${e.value}')
        .join(', ');
  }
}
