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
    this.liveConnected = true,
  });

  final WorkshopContext workshop;
  final bool liveConnected;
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
    final isDesktop =
        MediaQuery.of(context).size.width >= BeadLensTheme.desktopBreakpoint;

    return Scaffold(
      appBar: isDesktop
          ? null
          : AppBar(
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.workshop.workshop.name.toUpperCase()),
                  Row(
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: widget.liveConnected
                              ? BeadLensTheme.passGreen
                              : BeadLensTheme.arcAmber,
                        ),
                      ),
                      const SizedBox(width: 5),
                      Text(
                        'CODE ${widget.workshop.workshop.joinCode} · ${widget.workshop.profile.displayName}',
                        style: BeadLensTheme.mono(
                          size: 10.5,
                          color: BeadLensTheme.textMuted,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              actions: [
                if (loadedList.length >= 2)
                  IconButton(
                    tooltip: 'Compare before & after',
                    onPressed: () => _openCompare(context, loadedList),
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
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.fromLTRB(
            isDesktop ? 32 : 16,
            isDesktop ? 28 : 8,
            isDesktop ? 32 : 16,
            isDesktop ? 40 : 88,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1080),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (isDesktop) ...[
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'INSPECTION LEDGER',
                                style: BeadLensTheme.mono(
                                  size: 10.5,
                                  weight: FontWeight.w700,
                                  color: BeadLensTheme.arcAmber,
                                  letterSpacing: 1.2,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                widget.workshop.workshop.name,
                                style: BeadLensTheme.display(size: 34),
                              ),
                            ],
                          ),
                        ),
                        if (loadedList.length >= 2) ...[
                          OutlinedButton.icon(
                            onPressed: () => _openCompare(context, loadedList),
                            icon: const Icon(Icons.compare_rounded, size: 18),
                            label: const Text('Compare'),
                          ),
                          const SizedBox(width: 10),
                        ],
                        OutlinedButton.icon(
                          onPressed: () {
                            ref.invalidate(inspectionsProvider);
                            ref.invalidate(workshopSummaryProvider);
                          },
                          icon: const Icon(Icons.refresh_rounded, size: 18),
                          label: const Text('Refresh'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                  ],
                  const ModalityScopeBanner(compact: true),
                  const SizedBox(height: 14),
                  summaryAsync.when(
                    loading: () => const SizedBox(
                      height: 84,
                      child: Center(
                        child: LinearProgressIndicator(
                          color: BeadLensTheme.arcAmber,
                          backgroundColor: BeadLensTheme.surfaceElevated,
                        ),
                      ),
                    ),
                    error: (_, _) => const SizedBox.shrink(),
                    data: (summary) => _KpiStrip(summary: summary),
                  ),
                  const SizedBox(height: 16),
                  if (isDesktop)
                    Row(
                      children: [
                        SizedBox(
                          width: 320,
                          child: _SearchField(
                            onChanged: (v) =>
                                setState(() => _searchQuery = v.trim()),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _FilterBar(
                            activeFilter: activeFilter,
                            onSelect: (f) => ref
                                .read(statusFilterProvider.notifier)
                                .setFilter(f),
                          ),
                        ),
                      ],
                    )
                  else ...[
                    _SearchField(
                      onChanged: (v) => setState(() => _searchQuery = v.trim()),
                    ),
                    const SizedBox(height: 10),
                    _FilterBar(
                      activeFilter: activeFilter,
                      onSelect: (f) =>
                          ref.read(statusFilterProvider.notifier).setFilter(f),
                    ),
                  ],
                  const SizedBox(height: 16),
                  inspectionsAsync.when(
                    loading: () => const Padding(
                      padding: EdgeInsets.symmetric(vertical: 56),
                      child: Center(
                        child: CircularProgressIndicator(
                          color: BeadLensTheme.arcAmber,
                        ),
                      ),
                    ),
                    error: (err, _) => _ErrorCard(
                      message: 'Could not load inspections: $err',
                      onRetry: () =>
                          ref.read(inspectionsProvider.notifier).refresh(),
                    ),
                    data: (items) {
                      final query = _searchQuery.toLowerCase();
                      final filtered = query.isEmpty
                          ? items
                          : items.where((d) {
                              final tag = d.inspection.weldTag.toLowerCase();
                              final mat = (d.inspection.material ?? '')
                                  .toLowerCase();
                              return tag.contains(query) || mat.contains(query);
                            }).toList();

                      if (filtered.isEmpty) {
                        return _EmptyLedgerCard(
                          hasAnyItems: items.isNotEmpty,
                          onStartCapture: widget.onStartCapture,
                        );
                      }

                      if (isDesktop) {
                        return LayoutBuilder(
                          builder: (context, constraints) {
                            final cardWidth = (constraints.maxWidth - 14) / 2;
                            return Wrap(
                              spacing: 14,
                              runSpacing: 14,
                              children: [
                                for (final detail in filtered)
                                  SizedBox(
                                    width: cardWidth,
                                    child: _InspectionCard(
                                      detail: detail,
                                      onTap: () => widget.onOpenDetail(detail),
                                    ),
                                  ),
                              ],
                            );
                          },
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
          ),
        ),
      ),
    );
  }

  void _openCompare(BuildContext context, List<InspectionDetail> list) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CompareInspectionsScreen(inspections: list),
      ),
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField({required this.onChanged});

  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: onChanged,
      decoration: const InputDecoration(
        hintText: 'Search by weld tag or material…',
        prefixIcon: Icon(
          Icons.search_rounded,
          size: 19,
          color: BeadLensTheme.textMuted,
        ),
        isDense: true,
      ),
    );
  }
}

class _FilterBar extends StatelessWidget {
  const _FilterBar({required this.activeFilter, required this.onSelect});

  final InspectionStatus? activeFilter;
  final ValueChanged<InspectionStatus?> onSelect;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _FilterChip(
            label: 'All',
            selected: activeFilter == null,
            onTap: () => onSelect(null),
          ),
          const SizedBox(width: 8),
          _FilterChip(
            label: 'Needs Review',
            selected: activeFilter == InspectionStatus.needsReview,
            onTap: () => onSelect(InspectionStatus.needsReview),
          ),
          const SizedBox(width: 8),
          _FilterChip(
            label: 'Fail',
            selected: activeFilter == InspectionStatus.fail,
            onTap: () => onSelect(InspectionStatus.fail),
          ),
          const SizedBox(width: 8),
          _FilterChip(
            label: 'Pass',
            selected: activeFilter == InspectionStatus.pass,
            onTap: () => onSelect(InspectionStatus.pass),
          ),
        ],
      ),
    );
  }
}

class _KpiStrip extends StatelessWidget {
  const _KpiStrip({required this.summary});

  final WorkshopSummary summary;

  @override
  Widget build(BuildContext context) {
    final reviewed = summary.passCount + summary.failCount;
    final passPct = reviewed > 0
        ? '${((summary.passCount / reviewed) * 100).toStringAsFixed(0)}%'
        : '—';

    return Row(
      children: [
        Expanded(
          child: _KpiTile(
            label: 'TOTAL',
            value: '${summary.totalCount}',
            caption: 'Logged joints',
            accent: BeadLensTheme.textPrimary,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _KpiTile(
            label: 'REVIEW',
            value: '${summary.reviewCount}',
            caption: 'Pending verdict',
            accent: BeadLensTheme.arcAmber,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _KpiTile(
            label: 'FAIL',
            value: '${summary.failCount}',
            caption: 'Rework flagged',
            accent: BeadLensTheme.failRed,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _KpiTile(
            label: 'PASS',
            value: '${summary.passCount}',
            caption: 'Rate $passPct',
            accent: BeadLensTheme.passGreen,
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
    required this.caption,
    required this.accent,
  });

  final String label;
  final String value;
  final String caption;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: BeadLensTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: BeadLensTheme.border),
        boxShadow: BeadLensTheme.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(height: 2.5, color: accent.withValues(alpha: 0.72)),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 11),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: BeadLensTheme.mono(
                    size: 10,
                    weight: FontWeight.w700,
                    color: BeadLensTheme.textMuted,
                    letterSpacing: 0.8,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: BeadLensTheme.mono(
                    size: 23,
                    weight: FontWeight.w700,
                    color: accent,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  caption,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 10.5,
                    color: BeadLensTheme.textMuted,
                  ),
                ),
              ],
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
      showCheckmark: false,
      onSelected: (_) => onTap(),
      selectedColor: BeadLensTheme.arcAmberSoft,
      labelStyle: TextStyle(
        color: selected ? BeadLensTheme.arcAmber : BeadLensTheme.textMuted,
        fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
        fontSize: 12.5,
      ),
      side: BorderSide(
        color: selected ? BeadLensTheme.arcAmber : BeadLensTheme.border,
      ),
      backgroundColor: BeadLensTheme.surface,
    );
  }
}

class _ErrorCard extends StatelessWidget {
  const _ErrorCard({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: BeadLensTheme.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: BeadLensTheme.border),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.error_outline_rounded,
            color: BeadLensTheme.failRed,
            size: 34,
          ),
          const SizedBox(height: 8),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(color: BeadLensTheme.textMuted),
          ),
          const SizedBox(height: 14),
          OutlinedButton(onPressed: onRetry, child: const Text('Retry')),
        ],
      ),
    );
  }
}

class _EmptyLedgerCard extends StatelessWidget {
  const _EmptyLedgerCard({
    required this.hasAnyItems,
    required this.onStartCapture,
  });

  final bool hasAnyItems;
  final VoidCallback onStartCapture;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: BeadLensTheme.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: BeadLensTheme.border),
        boxShadow: BeadLensTheme.cardShadow,
      ),
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: BeadLensTheme.arcAmberSoft,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: BeadLensTheme.arcAmber.withValues(alpha: 0.3),
              ),
            ),
            child: const Icon(
              Icons.camera_enhance_outlined,
              size: 28,
              color: BeadLensTheme.arcAmber,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            hasAnyItems ? 'No matching welds' : 'No weld inspections yet',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 6),
          Text(
            hasAnyItems
                ? 'Try clearing the search query or selecting a different status filter.'
                : 'Use guided camera capture or upload a weld seam photo to start your workshop ledger.',
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: BeadLensTheme.textMuted,
              fontSize: 13,
            ),
          ),
          if (!hasAnyItems) ...[
            const SizedBox(height: 18),
            ElevatedButton.icon(
              onPressed: onStartCapture,
              icon: const Icon(Icons.center_focus_strong_rounded, size: 18),
              label: const Text('Inspect First Weld'),
            ),
          ],
        ],
      ),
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

    return Container(
      decoration: BoxDecoration(
        color: BeadLensTheme.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: BeadLensTheme.border),
        boxShadow: BeadLensTheme.cardShadow,
      ),
      clipBehavior: Clip.antiAlias,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(13),
            child: Row(
              children: [
                Container(
                  width: 82,
                  height: 82,
                  decoration: BoxDecoration(
                    color: BeadLensTheme.surfaceElevated,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: BeadLensTheme.border),
                  ),
                  clipBehavior: Clip.antiAlias,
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
                const SizedBox(width: 14),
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
                      const SizedBox(height: 7),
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
                                fontWeight: FontWeight.w500,
                                color: BeadLensTheme.textPrimary,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 7),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              '${detail.inspectorName} · $tiltText · $timestamp',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 11,
                                color: BeadLensTheme.textMuted,
                              ),
                            ),
                          ),
                          if (ins.material != null && ins.material!.isNotEmpty)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: BeadLensTheme.surfaceElevated,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                ins.material!,
                                style: const TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                  color: BeadLensTheme.textMuted,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 6),
                const Icon(
                  Icons.chevron_right_rounded,
                  color: BeadLensTheme.textMuted,
                ),
              ],
            ),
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
