import 'package:cu_conquist_client/cu_conquist_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';

import '../../client.dart';
import '../../core/app_theme.dart';
import '../../providers/inspection_provider.dart';
import '../../widgets/bounding_box_overlay.dart';
import '../../widgets/status_badges.dart';

/// Interactive weld inspection screen: bounding boxes, manual pin mode,
/// pass/fail verdict, and shareable report.
class InspectionDetailScreen extends ConsumerStatefulWidget {
  const InspectionDetailScreen({super.key, required this.initialDetail});

  final InspectionDetail initialDetail;

  @override
  ConsumerState<InspectionDetailScreen> createState() =>
      _InspectionDetailScreenState();
}

enum _OverlayMode { all, confirmed, raw }

class _InspectionDetailScreenState
    extends ConsumerState<InspectionDetailScreen> {
  late InspectionDetail _detail;
  bool _pinMode = false;
  bool _busy = false;
  _OverlayMode _overlayMode = _OverlayMode.all;
  int? _selectedFindingId;
  late InspectionStatus _verdict;
  late SeverityLevel _severity;
  late TextEditingController _notesCtrl;

  @override
  void initState() {
    super.initState();
    _detail = widget.initialDetail;
    _verdict =
        _detail.inspection.status == InspectionStatus.uploading ||
            _detail.inspection.status == InspectionStatus.analyzing
        ? InspectionStatus.needsReview
        : _detail.inspection.status;
    _severity = _detail.inspection.overallSeverity;
    _notesCtrl = TextEditingController(text: _detail.inspection.notes ?? '');
  }

  @override
  void dispose() {
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _reload() async {
    final fresh = await client.inspection.getInspectionDetail(
      _detail.inspection.id!,
    );
    if (!mounted) return;
    setState(() {
      _detail = fresh;
      _severity = fresh.inspection.overallSeverity;
    });
    ref.invalidate(inspectionsProvider);
    ref.invalidate(workshopSummaryProvider);
  }

  Future<void> _pinDefectAt(double normX, double normY) async {
    final result = await showModalBottomSheet<_ManualDefectInput>(
      context: context,
      backgroundColor: BeadLensTheme.surface,
      isScrollControlled: true,
      builder: (_) => const _ManualDefectSheet(),
    );
    if (result == null) return;

    setState(() => _busy = true);
    try {
      const boxSize = 0.18;
      await client.defect.addManualFinding(
        _detail.inspection.id!,
        result.category,
        result.severity,
        (normX - boxSize / 2).clamp(0.0, 1.0 - boxSize),
        (normY - boxSize / 2).clamp(0.0, 1.0 - boxSize),
        boxSize,
        boxSize,
        note: result.note,
      );
      if (mounted) setState(() => _pinMode = false);
      await _reload();
    } catch (e) {
      if (mounted) _showError('$e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _toggleConfirm(DefectFinding f) async {
    setState(() => _busy = true);
    try {
      await client.defect.updateFinding(
        f.id!,
        confirmed: !f.confirmed,
      );
      await _reload();
    } catch (e) {
      if (mounted) _showError('$e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _editFinding(DefectFinding f) async {
    final result = await showModalBottomSheet<_ManualDefectInput>(
      context: context,
      backgroundColor: BeadLensTheme.surface,
      isScrollControlled: true,
      builder: (_) => _ManualDefectSheet(
        title: 'Edit Finding',
        submitLabel: 'Save Changes',
        initialCategory: f.category,
        initialSeverity: f.severity,
        initialNote: f.note,
      ),
    );
    if (result == null) return;

    setState(() => _busy = true);
    try {
      await client.defect.updateFinding(
        f.id!,
        category: result.category,
        severity: result.severity,
        note: result.note,
      );
      await _reload();
    } catch (e) {
      if (mounted) _showError('$e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _deleteFinding(DefectFinding f) async {
    setState(() => _busy = true);
    try {
      await client.defect.deleteFinding(f.id!);
      await _reload();
    } catch (e) {
      if (mounted) _showError('$e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _saveVerdict() async {
    setState(() => _busy = true);
    try {
      final updated = await client.inspection.reviewInspection(
        _detail.inspection.id!,
        _verdict,
        _severity,
        notes: _notesCtrl.text,
      );
      if (!mounted) return;
      setState(() => _detail = updated);
      ref.invalidate(inspectionsProvider);
      ref.invalidate(workshopSummaryProvider);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Saved verdict: ${_verdict.label}'),
          backgroundColor: BeadLensTheme.passGreen,
        ),
      );
    } catch (e) {
      if (mounted) _showError('$e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _openReport() async {
    setState(() => _busy = true);
    try {
      final payload = await client.report.getReportPayload(
        _detail.inspection.id!,
      );
      if (!mounted) return;
      setState(() => _busy = false);
      await showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          backgroundColor: BeadLensTheme.surface,
          title: Text('REPORT · ${payload.weldTag}'),
          content: SingleChildScrollView(
            child: SelectableText(
              payload.plainTextReport,
              style: BeadLensTheme.mono(size: 11.5),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Clipboard.setData(
                  ClipboardData(text: payload.plainTextReport),
                );
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Report copied to clipboard.')),
                );
              },
              child: const Text('Copy'),
            ),
            ElevatedButton.icon(
              onPressed: () async {
                Navigator.of(ctx).pop();
                await SharePlus.instance.share(
                  ShareParams(
                    text: payload.plainTextReport,
                    subject: 'BeadLens Report — ${payload.weldTag}',
                  ),
                );
              },
              icon: const Icon(Icons.share_rounded, size: 18),
              label: const Text('Share'),
            ),
          ],
        ),
      );
    } catch (e) {
      if (mounted) {
        setState(() => _busy = false);
        _showError('$e');
      }
    }
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), backgroundColor: BeadLensTheme.failRed),
    );
  }

  Future<void> _confirmAndDelete() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: BeadLensTheme.surface,
        title: const Text('Delete Inspection?'),
        content: Text(
          'Remove ${_detail.inspection.weldTag} and its stored photo from the workshop ledger?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: BeadLensTheme.failRed,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    setState(() => _busy = true);
    try {
      await ref
          .read(inspectionsProvider.notifier)
          .deleteInspection(_detail.inspection.id!);
      if (!mounted) return;
      Navigator.of(context).pop();
    } catch (e) {
      if (mounted) {
        setState(() => _busy = false);
        _showError('$e');
      }
    }
  }

  String? _extractAiTriageNote(String? notes) {
    if (notes == null) return null;
    final trimmed = notes.trim();
    if (trimmed.isEmpty) return null;
    if (trimmed.startsWith('Surface Assessment:')) {
      return trimmed.replaceFirst('Surface Assessment:', '').trim();
    }
    if (trimmed.startsWith('AI Triage (Gemini):')) {
      return trimmed.replaceFirst('AI Triage (Gemini):', '').trim();
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final ins = _detail.inspection;
    final isManualFallback = ins.analysisSource == 'manual_review_fallback';
    final aiSummary = _extractAiTriageNote(ins.notes);
    final visibleFindings = switch (_overlayMode) {
      _OverlayMode.all => _detail.findings,
      _OverlayMode.confirmed =>
        _detail.findings.where((f) => f.confirmed).toList(),
      _OverlayMode.raw => const <DefectFinding>[],
    };
    final isDesktop = MediaQuery.of(context).size.width >= 960;

    final viewerWidgets = <Widget>[
      Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: BeadLensTheme.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: BeadLensTheme.border),
          boxShadow: BeadLensTheme.cardShadow,
        ),
        child: Column(
          children: [
            BoundingBoxOverlay(
              imageUrl: _detail.signedImageUrl,
              findings: visibleFindings,
              imageWidth: ins.imageWidth,
              imageHeight: ins.imageHeight,
              pinMode: _pinMode,
              selectedFindingId: _selectedFindingId,
              onTapNormalized: _pinDefectAt,
              onSelectFinding: (f) => setState(() => _selectedFindingId = f.id),
            ),
            const SizedBox(height: 10),
            SegmentedButton<_OverlayMode>(
              segments: const [
                ButtonSegment(
                  value: _OverlayMode.all,
                  label: Text('All Boxes'),
                ),
                ButtonSegment(
                  value: _OverlayMode.confirmed,
                  label: Text('Confirmed'),
                ),
                ButtonSegment(
                  value: _OverlayMode.raw,
                  label: Text('Raw Photo'),
                ),
              ],
              selected: {_overlayMode},
              onSelectionChanged: (s) => setState(() => _overlayMode = s.first),
            ),
          ],
        ),
      ),
      const SizedBox(height: 12),
      Row(
        children: [
          Expanded(
            child: OutlinedButton.icon(
              onPressed: _busy
                  ? null
                  : () => setState(() => _pinMode = !_pinMode),
              icon: Icon(
                _pinMode
                    ? Icons.close_rounded
                    : Icons.add_location_alt_outlined,
                color: _pinMode ? BeadLensTheme.arcAmber : null,
              ),
              label: Text(_pinMode ? 'Cancel Pin' : 'Pin Defect'),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: OutlinedButton.icon(
              onPressed: _busy ? null : _openReport,
              icon: const Icon(Icons.ios_share_rounded),
              label: const Text('Report'),
            ),
          ),
        ],
      ),
      if (isDesktop) ...[
        const SizedBox(height: 14),
        const ModalityScopeBanner(compact: true),
      ],
    ];

    final detailsWidgets = <Widget>[
      Container(
        padding: const EdgeInsets.all(11),
        decoration: BoxDecoration(
          color: isManualFallback
              ? BeadLensTheme.arcAmberSoft
              : BeadLensTheme.infoBlue.withValues(alpha: 0.07),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isManualFallback
                ? BeadLensTheme.arcAmber.withValues(alpha: 0.35)
                : BeadLensTheme.infoBlue.withValues(alpha: 0.3),
          ),
        ),
        child: Row(
          children: [
            Icon(
              isManualFallback
                  ? Icons.edit_note_rounded
                  : Icons.verified_outlined,
              size: 18,
              color: isManualFallback
                  ? BeadLensTheme.arcAmber
                  : BeadLensTheme.infoBlue,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                isManualFallback
                    ? 'Visual Review Mode — tap "Pin Defect" to annotate visible surface flaws.'
                    : 'Automated surface screening complete. Confirm or adjust findings below.',
                style: const TextStyle(
                  fontSize: 12.5,
                  color: BeadLensTheme.textPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
      if (aiSummary != null) ...[
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: BeadLensTheme.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: BeadLensTheme.infoBlue.withValues(alpha: 0.35),
            ),
            boxShadow: BeadLensTheme.cardShadow,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.fact_check_outlined,
                    size: 16,
                    color: BeadLensTheme.infoBlue,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'SURFACE ASSESSMENT',
                    style: BeadLensTheme.mono(
                      size: 11,
                      weight: FontWeight.w700,
                      color: BeadLensTheme.infoBlue,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                aiSummary,
                style: const TextStyle(
                  fontSize: 13,
                  height: 1.45,
                  color: BeadLensTheme.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ],
      const SizedBox(height: 12),
      _NdtImpactCard(findings: _detail.findings),
      const SizedBox(height: 12),
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          StatusPill(label: ins.status.label, color: ins.status.color),
          StatusPill(
            label: 'SEV: ${ins.overallSeverity.label}',
            color: ins.overallSeverity.color,
          ),
          if (ins.tiltDegrees != null)
            StatusPill(
              label: 'TILT ${ins.tiltDegrees!.toStringAsFixed(0)}°',
              color: BeadLensTheme.infoBlue,
            ),
          if (ins.material != null && ins.material!.isNotEmpty)
            StatusPill(
              label: ins.material!.toUpperCase(),
              color: BeadLensTheme.textMuted,
            ),
        ],
      ),
      const SizedBox(height: 18),
      Text(
        'SURFACE FINDINGS (${_detail.findings.length})',
        style: BeadLensTheme.mono(
          size: 11,
          weight: FontWeight.w700,
          color: BeadLensTheme.textMuted,
          letterSpacing: 0.8,
        ),
      ),
      const SizedBox(height: 8),
      if (_detail.findings.isEmpty)
        const Card(
          child: Padding(
            padding: EdgeInsets.all(14),
            child: Text(
              'No defect boxes recorded yet. Tap "Pin Defect" to mark a surface flaw, or mark Pass if the weld bead is clean.',
              style: TextStyle(color: BeadLensTheme.textMuted, fontSize: 13),
            ),
          ),
        )
      else
        for (final f in _detail.findings) ...[
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(
                color: _selectedFindingId == f.id
                    ? f.severity.color
                    : BeadLensTheme.border,
                width: _selectedFindingId == f.id ? 2.0 : 1.0,
              ),
            ),
            child: ListTile(
              onTap: () => setState(() => _selectedFindingId = f.id),
              leading: Icon(
                f.confirmed
                    ? Icons.verified_rounded
                    : Icons.radio_button_unchecked_rounded,
                color: f.confirmed
                    ? BeadLensTheme.passGreen
                    : BeadLensTheme.arcAmber,
              ),
              title: Text(
                f.category.label,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: Text(
                '${f.severity.label} · ${f.source == 'inspector' ? 'INSPECTOR' : 'SCAN'}'
                '${f.confidence != null ? ' · ${(f.confidence! * 100).toStringAsFixed(0)}%' : ''}'
                '${f.note != null ? '\n${f.note}' : ''}',
                style: const TextStyle(
                  fontSize: 12,
                  color: BeadLensTheme.textMuted,
                ),
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    tooltip: 'Edit finding',
                    onPressed: _busy ? null : () => _editFinding(f),
                    icon: const Icon(Icons.edit_outlined, size: 19),
                  ),
                  IconButton(
                    tooltip: f.confirmed ? 'Unconfirm' : 'Confirm',
                    onPressed: _busy ? null : () => _toggleConfirm(f),
                    icon: const Icon(Icons.check_rounded, size: 20),
                  ),
                  IconButton(
                    tooltip: 'Delete finding',
                    onPressed: _busy ? null : () => _deleteFinding(f),
                    icon: const Icon(
                      Icons.delete_outline_rounded,
                      size: 20,
                      color: BeadLensTheme.failRed,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
        ],
      const SizedBox(height: 14),
      Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: BeadLensTheme.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: BeadLensTheme.border),
          boxShadow: BeadLensTheme.cardShadow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Inspector Verdict',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 10),
            SegmentedButton<InspectionStatus>(
              segments: const [
                ButtonSegment(
                  value: InspectionStatus.pass,
                  label: Text('Pass'),
                ),
                ButtonSegment(
                  value: InspectionStatus.needsReview,
                  label: Text('Review'),
                ),
                ButtonSegment(
                  value: InspectionStatus.fail,
                  label: Text('Fail'),
                ),
              ],
              selected: {_verdict},
              onSelectionChanged: _busy
                  ? null
                  : (s) => setState(() => _verdict = s.first),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<SeverityLevel>(
              initialValue: _severity,
              decoration: const InputDecoration(
                labelText: 'Overall Surface Severity',
              ),
              items: SeverityLevel.values
                  .map(
                    (s) => DropdownMenuItem(value: s, child: Text(s.label)),
                  )
                  .toList(),
              onChanged: _busy
                  ? null
                  : (v) {
                      if (v != null) setState(() => _severity = v);
                    },
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _notesCtrl,
              enabled: !_busy,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Inspector Notes',
                hintText: 'e.g. Grind undercut and re-weld pass 2',
              ),
            ),
            const SizedBox(height: 14),
            ElevatedButton(
              onPressed: _busy ? null : _saveVerdict,
              child: _busy
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Text('Save Verdict'),
            ),
          ],
        ),
      ),
      if (!isDesktop) ...[
        const SizedBox(height: 14),
        const ModalityScopeBanner(compact: true),
      ],
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(ins.weldTag),
        actions: [
          IconButton(
            tooltip: 'Share report',
            onPressed: _busy ? null : _openReport,
            icon: const Icon(Icons.description_outlined),
          ),
          IconButton(
            tooltip: 'Delete inspection',
            onPressed: _busy ? null : _confirmAndDelete,
            icon: const Icon(
              Icons.delete_outline_rounded,
              color: BeadLensTheme.failRed,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          isDesktop ? 28 : 16,
          10,
          isDesktop ? 28 : 16,
          36,
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1180),
            child: isDesktop
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 11,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: viewerWidgets,
                        ),
                      ),
                      const SizedBox(width: 22),
                      Expanded(
                        flex: 9,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: detailsWidgets,
                        ),
                      ),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      ...viewerWidgets,
                      const SizedBox(height: 14),
                      ...detailsWidgets,
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

class _ManualDefectInput {
  _ManualDefectInput({
    required this.category,
    required this.severity,
    this.note,
  });

  final DefectCategory category;
  final SeverityLevel severity;
  final String? note;
}

class _ManualDefectSheet extends StatefulWidget {
  const _ManualDefectSheet({
    this.title = 'Pin Surface Defect',
    this.submitLabel = 'Add Defect Pin',
    this.initialCategory = DefectCategory.surfacePorosity,
    this.initialSeverity = SeverityLevel.medium,
    this.initialNote,
  });

  final String title;
  final String submitLabel;
  final DefectCategory initialCategory;
  final SeverityLevel initialSeverity;
  final String? initialNote;

  @override
  State<_ManualDefectSheet> createState() => _ManualDefectSheetState();
}

class _ManualDefectSheetState extends State<_ManualDefectSheet> {
  late DefectCategory _category;
  late SeverityLevel _severity;
  late final TextEditingController _noteCtrl;

  @override
  void initState() {
    super.initState();
    _category = widget.initialCategory == DefectCategory.noVisibleDefect
        ? DefectCategory.surfacePorosity
        : widget.initialCategory;
    _severity = widget.initialSeverity == SeverityLevel.none
        ? SeverityLevel.medium
        : widget.initialSeverity;
    _noteCtrl = TextEditingController(text: widget.initialNote ?? '');
  }

  @override
  void dispose() {
    _noteCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        20,
        20,
        MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            widget.title,
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 14),
          DropdownButtonFormField<DefectCategory>(
            initialValue: _category,
            decoration: const InputDecoration(labelText: 'Defect Category'),
            items: DefectCategory.values
                .where((c) => c != DefectCategory.noVisibleDefect)
                .map((c) => DropdownMenuItem(value: c, child: Text(c.label)))
                .toList(),
            onChanged: (v) {
              if (v != null) setState(() => _category = v);
            },
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<SeverityLevel>(
            initialValue: _severity,
            decoration: const InputDecoration(labelText: 'Severity'),
            items: SeverityLevel.values
                .where((s) => s != SeverityLevel.none)
                .map((s) => DropdownMenuItem(value: s, child: Text(s.label)))
                .toList(),
            onChanged: (v) {
              if (v != null) setState(() => _severity = v);
            },
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _noteCtrl,
            decoration: const InputDecoration(
              labelText: 'Note (optional)',
              hintText: 'e.g. Clustered pores along toe',
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop(
                _ManualDefectInput(
                  category: _category,
                  severity: _severity,
                  note: _noteCtrl.text,
                ),
              );
            },
            child: Text(widget.submitLabel),
          ),
        ],
      ),
    );
  }
}

class _NdtImpactCard extends StatelessWidget {
  const _NdtImpactCard({required this.findings});

  final List<DefectFinding> findings;

  @override
  Widget build(BuildContext context) {
    final areaPct =
        (findings.fold<double>(
                  0.0,
                  (sum, f) => sum + (f.boxWidth * f.boxHeight),
                ) *
                100.0)
            .clamp(0.0, 100.0);

    final impact = _describeNdtImpact(findings);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'NDT IMPACT & COVERAGE',
                  style: BeadLensTheme.mono(
                    size: 11,
                    weight: FontWeight.w700,
                    color: BeadLensTheme.textMuted,
                  ),
                ),
                StatusPill(
                  label: '${areaPct.toStringAsFixed(1)}% FRAME AREA',
                  color: areaPct >= 15
                      ? BeadLensTheme.failRed
                      : areaPct > 0
                      ? BeadLensTheme.arcAmber
                      : BeadLensTheme.passGreen,
                  compact: true,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              impact,
              style: const TextStyle(
                fontSize: 12.5,
                height: 1.4,
                color: BeadLensTheme.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  static String _describeNdtImpact(List<DefectFinding> findings) {
    if (findings.isEmpty) {
      return 'No visible surface discontinuities flagged. Visual surface baseline clear; verify internal soundness via RT/UT if code-mandated.';
    }
    final cats = findings.map((f) => f.category).toSet();
    if (cats.contains(DefectCategory.crack)) {
      return 'High Structural Risk: Surface cracks act as stress concentrators under load. Grind out discontinuity, re-weld, and verify with Dye Penetrant (PT).';
    }
    if (cats.contains(DefectCategory.undercut) ||
        cats.contains(DefectCategory.overlap) ||
        cats.contains(DefectCategory.surfacePorosity) ||
        cats.contains(DefectCategory.slagInclusion)) {
      return 'Moderate Integrity Impact: Surface cavities, slag, or toe undercut reduce effective throat thickness and fatigue life. Dress weld and re-inspect.';
    }
    if (cats.contains(DefectCategory.spatter)) {
      return 'Surface Prep Impact: Spatter droplets pose minimal direct structural risk but interfere with coating and NDE. Wire-brush or chip clean.';
    }
    return 'Surface Anomaly Flagged: Review marked regions and confirm severity before structural sign-off.';
  }
}
