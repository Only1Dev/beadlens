import 'package:cu_conquist_client/cu_conquist_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/app_theme.dart';
import '../../providers/inspection_provider.dart';
import '../../providers/workshop_provider.dart';
import '../../widgets/status_badges.dart';

/// Workshop analytics, defect category breakdown, and team roster.
class SummaryTeamScreen extends ConsumerWidget {
  const SummaryTeamScreen({super.key, required this.workshop});

  final WorkshopContext workshop;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summaryAsync = ref.watch(workshopSummaryProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('WORKSHOP & SUMMARY'),
        actions: [
          IconButton(
            tooltip: 'Sign out',
            onPressed: () => ref.read(workshopProvider.notifier).signOut(),
            icon: const Icon(Icons.logout_rounded),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    workshop.workshop.name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Text(
                        'Join Code: ',
                        style: const TextStyle(color: BeadLensTheme.textMuted),
                      ),
                      Text(
                        workshop.workshop.joinCode,
                        style: BeadLensTheme.mono(
                          size: 16,
                          weight: FontWeight.w700,
                          color: BeadLensTheme.arcAmber,
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton(
                        tooltip: 'Copy join code',
                        iconSize: 18,
                        onPressed: () {
                          Clipboard.setData(
                            ClipboardData(text: workshop.workshop.joinCode),
                          );
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Workshop join code copied.'),
                            ),
                          );
                        },
                        icon: const Icon(Icons.copy_rounded),
                      ),
                    ],
                  ),
                  const Text(
                    'Share this code with another inspector to sync weld records in real time.',
                    style: TextStyle(
                      fontSize: 12,
                      color: BeadLensTheme.textMuted,
                    ),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: () async {
                      final confirmed = await showDialog<bool>(
                        context: context,
                        builder: (ctx) => AlertDialog(
                          backgroundColor: BeadLensTheme.surface,
                          title: const Text('Leave Workshop?'),
                          content: Text(
                            'Leave ${workshop.workshop.name}? Past inspections stay in its ledger, and you can create or join another workshop right away.',
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.of(ctx).pop(false),
                              child: const Text('Cancel'),
                            ),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: BeadLensTheme.arcAmber,
                                foregroundColor: const Color(0xFF111418),
                              ),
                              onPressed: () => Navigator.of(ctx).pop(true),
                              child: const Text('Leave'),
                            ),
                          ],
                        ),
                      );
                      if (confirmed != true) return;
                      try {
                        await ref
                            .read(workshopProvider.notifier)
                            .leaveWorkshop();
                      } catch (e) {
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Could not leave workshop: $e'),
                              backgroundColor: BeadLensTheme.failRed,
                            ),
                          );
                        }
                      }
                    },
                    icon: const Icon(Icons.exit_to_app_rounded, size: 18),
                    label: const Text('Leave / Switch Workshop'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          summaryAsync.when(
            loading: () => const Card(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Center(child: CircularProgressIndicator()),
              ),
            ),
            error: (err, _) => Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text('Could not load summary: $err'),
              ),
            ),
            data: (summary) => Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _PassRateBar(summary: summary),
                    const Divider(height: 24),
                    const Text(
                      'Surface Defect Breakdown',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    if (summary.categoryCounts.isEmpty)
                      const Text(
                        'No defect findings recorded yet.',
                        style: TextStyle(
                          color: BeadLensTheme.textMuted,
                          fontSize: 13,
                        ),
                      )
                    else
                      for (final entry in summary.categoryCounts.entries) ...[
                        _BreakdownBar(
                          label: entry.key,
                          count: entry.value,
                          maxCount: summary.categoryCounts.values.fold<int>(
                            1,
                            (a, b) => a > b ? a : b,
                          ),
                        ),
                        const SizedBox(height: 8),
                      ],
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Inspectors (${workshop.members.length})',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  for (final member in workshop.members)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.person_outline_rounded,
                            size: 18,
                            color: BeadLensTheme.textMuted,
                          ),
                          const SizedBox(width: 10),
                          Expanded(child: Text(member.displayName)),
                          StatusPill(
                            label: member.role.name.toUpperCase(),
                            color: member.role == InspectorRole.lead
                                ? BeadLensTheme.arcAmber
                                : BeadLensTheme.infoBlue,
                            compact: true,
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          const ModalityScopeBanner(),
        ],
      ),
    );
  }
}

class _BreakdownBar extends StatelessWidget {
  const _BreakdownBar({
    required this.label,
    required this.count,
    required this.maxCount,
  });

  final String label;
  final int count;
  final int maxCount;

  @override
  Widget build(BuildContext context) {
    final ratio = (count / maxCount).clamp(0.0, 1.0);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(fontSize: 13)),
            Text(
              '$count',
              style: BeadLensTheme.mono(
                size: 12,
                color: BeadLensTheme.arcAmber,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: ratio,
            minHeight: 7,
            backgroundColor: BeadLensTheme.surfaceElevated,
            color: BeadLensTheme.arcAmber,
          ),
        ),
      ],
    );
  }
}

class _PassRateBar extends StatelessWidget {
  const _PassRateBar({required this.summary});

  final WorkshopSummary summary;

  @override
  Widget build(BuildContext context) {
    final reviewed = summary.passCount + summary.failCount;
    final passRate = reviewed > 0 ? summary.passCount / reviewed : 0.0;
    final pctLabel = reviewed > 0
        ? '${(passRate * 100).toStringAsFixed(0)}%'
        : '—';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Reviewed Weld Pass Rate',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
            ),
            Text(
              pctLabel,
              style: BeadLensTheme.mono(
                size: 16,
                weight: FontWeight.w700,
                color: passRate >= 0.7 || reviewed == 0
                    ? BeadLensTheme.passGreen
                    : BeadLensTheme.arcAmber,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(5),
          child: LinearProgressIndicator(
            value: passRate,
            minHeight: 8,
            backgroundColor: BeadLensTheme.surfaceElevated,
            color: BeadLensTheme.passGreen,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          '${summary.passCount} Pass · ${summary.failCount} Fail · ${summary.reviewCount} Pending Review',
          style: const TextStyle(
            fontSize: 12,
            color: BeadLensTheme.textMuted,
          ),
        ),
      ],
    );
  }
}
