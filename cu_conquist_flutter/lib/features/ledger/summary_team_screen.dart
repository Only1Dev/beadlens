import 'dart:math' as math;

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
    final isDesktop =
        MediaQuery.of(context).size.width >= BeadLensTheme.desktopBreakpoint;

    final analyticsColumn = summaryAsync.when(
      loading: () => const _PaperCard(
        child: Padding(
          padding: EdgeInsets.all(36),
          child: Center(
            child: CircularProgressIndicator(color: BeadLensTheme.arcAmber),
          ),
        ),
      ),
      error: (err, _) => _PaperCard(
        child: Text('Could not load summary: $err'),
      ),
      data: (summary) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _PaperCard(child: _PassRateGaugeSection(summary: summary)),
          const SizedBox(height: 14),
          _PaperCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'SURFACE DEFECT DISTRIBUTION',
                  style: BeadLensTheme.mono(
                    size: 11,
                    weight: FontWeight.w700,
                    color: BeadLensTheme.textMuted,
                    letterSpacing: 0.8,
                  ),
                ),
                const SizedBox(height: 14),
                if (summary.categoryCounts.isEmpty)
                  const Text(
                    'No surface defect findings recorded yet.',
                    style: TextStyle(
                      color: BeadLensTheme.textMuted,
                      fontSize: 13,
                    ),
                  )
                else
                  for (final entry in summary.categoryCounts.entries) ...[
                    _BreakdownBar(
                      label: _prettyCategoryKey(entry.key),
                      count: entry.value,
                      maxCount: summary.categoryCounts.values.fold<int>(
                        1,
                        (a, b) => a > b ? a : b,
                      ),
                    ),
                    const SizedBox(height: 10),
                  ],
              ],
            ),
          ),
        ],
      ),
    );

    final workshopColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _PaperCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'WORKSHOP CREDENTIALS',
                style: BeadLensTheme.mono(
                  size: 11,
                  weight: FontWeight.w700,
                  color: BeadLensTheme.textMuted,
                  letterSpacing: 0.8,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                workshop.workshop.name,
                style: BeadLensTheme.display(size: 26),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: BeadLensTheme.canvas,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: BeadLensTheme.border),
                ),
                child: Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'TEAM JOIN CODE',
                          style: BeadLensTheme.mono(
                            size: 9.5,
                            color: BeadLensTheme.textMuted,
                            letterSpacing: 0.9,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          workshop.workshop.joinCode,
                          style: BeadLensTheme.mono(
                            size: 22,
                            weight: FontWeight.w700,
                            color: BeadLensTheme.arcAmber,
                            letterSpacing: 2.2,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    OutlinedButton.icon(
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
                      icon: const Icon(Icons.copy_rounded, size: 16),
                      label: const Text('Copy'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Share this code with another inspector to synchronize weld inspections and reports live.',
                style: TextStyle(
                  fontSize: 12,
                  height: 1.4,
                  color: BeadLensTheme.textMuted,
                ),
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => _confirmLeave(context, ref),
                  icon: const Icon(Icons.exit_to_app_rounded, size: 18),
                  label: const Text('Leave / Switch Workshop'),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        _PaperCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'INSPECTORS (${workshop.members.length})',
                style: BeadLensTheme.mono(
                  size: 11,
                  weight: FontWeight.w700,
                  color: BeadLensTheme.textMuted,
                  letterSpacing: 0.8,
                ),
              ),
              const SizedBox(height: 12),
              for (final member in workshop.members)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 16,
                        backgroundColor: BeadLensTheme.surfaceElevated,
                        child: Text(
                          _initials(member.displayName),
                          style: BeadLensTheme.mono(
                            size: 11,
                            weight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          member.displayName,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 13.5,
                          ),
                        ),
                      ),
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
        const SizedBox(height: 14),
        const ModalityScopeBanner(),
      ],
    );

    return Scaffold(
      appBar: isDesktop
          ? null
          : AppBar(
              title: const Text('WORKSHOP & SUMMARY'),
              actions: [
                IconButton(
                  tooltip: 'Sign out',
                  onPressed: () =>
                      ref.read(workshopProvider.notifier).signOut(),
                  icon: const Icon(Icons.logout_rounded),
                ),
              ],
            ),
      body: SingleChildScrollView(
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
                  Text(
                    'ANALYTICS & ROSTER',
                    style: BeadLensTheme.mono(
                      size: 10.5,
                      weight: FontWeight.w700,
                      color: BeadLensTheme.arcAmber,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Summary & Team',
                    style: BeadLensTheme.display(size: 34),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 11, child: analyticsColumn),
                      const SizedBox(width: 18),
                      Expanded(flex: 9, child: workshopColumn),
                    ],
                  ),
                ] else ...[
                  workshopColumn,
                  const SizedBox(height: 14),
                  analyticsColumn,
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _confirmLeave(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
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
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Leave'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    try {
      await ref.read(workshopProvider.notifier).leaveWorkshop();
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
  }

  static String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return 'IN';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  static String _prettyCategoryKey(String key) {
    for (final c in DefectCategory.values) {
      if (c.name == key) return c.label;
    }
    return key;
  }
}

class _PaperCard extends StatelessWidget {
  const _PaperCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: BeadLensTheme.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: BeadLensTheme.border),
        boxShadow: BeadLensTheme.cardShadow,
      ),
      child: child,
    );
  }
}

class _PassRateGaugeSection extends StatelessWidget {
  const _PassRateGaugeSection({required this.summary});

  final WorkshopSummary summary;

  @override
  Widget build(BuildContext context) {
    final reviewed = summary.passCount + summary.failCount;
    final passRate = reviewed > 0 ? summary.passCount / reviewed : 0.0;
    final pctLabel = reviewed > 0
        ? '${(passRate * 100).toStringAsFixed(0)}%'
        : '—';

    return Row(
      children: [
        SizedBox(
          width: 96,
          height: 96,
          child: CustomPaint(
            painter: _ArcGaugePainter(
              progress: passRate,
              color: reviewed == 0 || passRate >= 0.7
                  ? BeadLensTheme.passGreen
                  : BeadLensTheme.arcAmber,
            ),
            child: Center(
              child: Text(
                pctLabel,
                style: BeadLensTheme.mono(
                  size: 20,
                  weight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 20),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'REVIEWED PASS RATE',
                style: BeadLensTheme.mono(
                  size: 11,
                  weight: FontWeight.w700,
                  color: BeadLensTheme.textMuted,
                  letterSpacing: 0.8,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                reviewed == 0
                    ? 'Awaiting reviewed welds'
                    : '${summary.passCount} of $reviewed reviewed joints passed',
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '${summary.passCount} Pass · ${summary.failCount} Fail · ${summary.reviewCount} Pending Review',
                style: const TextStyle(
                  fontSize: 12.5,
                  color: BeadLensTheme.textMuted,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ArcGaugePainter extends CustomPainter {
  _ArcGaugePainter({required this.progress, required this.color});

  final double progress;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (math.min(size.width, size.height) - 10) / 2;

    final track = Paint()
      ..color = BeadLensTheme.surfaceElevated
      ..style = PaintingStyle.stroke
      ..strokeWidth = 9
      ..strokeCap = StrokeCap.round;

    final active = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 9
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, track);
    if (progress > 0) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        -math.pi / 2,
        2 * math.pi * progress.clamp(0.0, 1.0),
        false,
        active,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _ArcGaugePainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.color != color;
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
            Text(
              label,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
            ),
            Text(
              '$count',
              style: BeadLensTheme.mono(
                size: 12,
                weight: FontWeight.w700,
                color: BeadLensTheme.arcAmber,
              ),
            ),
          ],
        ),
        const SizedBox(height: 5),
        ClipRRect(
          borderRadius: BorderRadius.circular(5),
          child: LinearProgressIndicator(
            value: ratio,
            minHeight: 8,
            backgroundColor: BeadLensTheme.surfaceElevated,
            color: BeadLensTheme.arcAmber,
          ),
        ),
      ],
    );
  }
}
