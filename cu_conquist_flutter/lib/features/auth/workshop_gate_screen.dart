import 'package:cu_conquist_client/cu_conquist_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../../client.dart';
import '../../core/app_theme.dart';
import '../../providers/workshop_provider.dart';
import '../../widgets/beadlens_logo.dart';
import '../../widgets/status_badges.dart';

/// Root gate handling authentication and workshop membership.
class WorkshopGateScreen extends ConsumerWidget {
  const WorkshopGateScreen({super.key, this.authenticatedBuilder});

  /// Builder invoked once the user is signed in AND has joined a workshop.
  final Widget Function(BuildContext context, WorkshopContext workshop)?
  authenticatedBuilder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authAsync = ref.watch(authStateProvider);
    final isSignedIn = authAsync.value ?? client.auth.isAuthenticated;

    if (!isSignedIn) {
      return const _SignInView();
    }

    final workshopAsync = ref.watch(workshopProvider);
    return workshopAsync.when(
      loading: () => const Scaffold(
        body: Center(
          child: CircularProgressIndicator(color: BeadLensTheme.arcAmber),
        ),
      ),
      error: (err, _) => Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: BeadLensTheme.surface,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: BeadLensTheme.border),
                  boxShadow: BeadLensTheme.cardShadow,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.cloud_off_rounded,
                      size: 40,
                      color: BeadLensTheme.failRed,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Could not load workshop',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '$err',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: BeadLensTheme.textMuted,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 18),
                    ElevatedButton(
                      onPressed: () =>
                          ref.read(workshopProvider.notifier).refresh(),
                      child: const Text('Retry Connection'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      data: (workshopContext) {
        if (workshopContext == null) {
          return const _WorkshopOnboardingView();
        }
        if (authenticatedBuilder != null) {
          return authenticatedBuilder!(context, workshopContext);
        }
        return _WorkshopReadyPreview(contextData: workshopContext);
      },
    );
  }
}

class _SignInView extends StatelessWidget {
  const _SignInView();

  @override
  Widget build(BuildContext context) {
    final isWide =
        MediaQuery.of(context).size.width >= BeadLensTheme.desktopBreakpoint;

    if (isWide) {
      return Scaffold(
        body: Row(
          children: [
            // Left editorial panel with drafting dot-grid.
            Expanded(
              flex: 11,
              child: Container(
                decoration: const BoxDecoration(
                  color: BeadLensTheme.surfaceElevated,
                  border: Border(
                    right: BorderSide(color: BeadLensTheme.border),
                  ),
                ),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    const CustomPaint(painter: DraftingGridPainter()),
                    SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 56,
                          vertical: 48,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const BeadLensLogo(size: 40),
                                const SizedBox(width: 12),
                                Text(
                                  'BEADLENS',
                                  style: BeadLensTheme.mono(
                                    size: 16,
                                    weight: FontWeight.w700,
                                    letterSpacing: 2.0,
                                  ),
                                ),
                              ],
                            ),
                            const Spacer(),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: BeadLensTheme.arcAmberSoft,
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(
                                  color: BeadLensTheme.arcAmber.withValues(
                                    alpha: 0.35,
                                  ),
                                ),
                              ),
                              child: Text(
                                'VISUAL WELD QUALITY PLATFORM',
                                style: BeadLensTheme.mono(
                                  size: 10.5,
                                  weight: FontWeight.w700,
                                  color: BeadLensTheme.arcAmber,
                                  letterSpacing: 1.0,
                                ),
                              ),
                            ),
                            const SizedBox(height: 18),
                            Text(
                              'Precision surface screening,\nbuilt for the shop floor.',
                              style: BeadLensTheme.display(
                                size: 46,
                                weight: FontWeight.w700,
                                height: 1.06,
                              ),
                            ),
                            const SizedBox(height: 16),
                            ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 440),
                              child: const Text(
                                'Coach perpendicular weld captures with live tilt and glare telemetry, annotate surface discontinuities, and synchronize inspection reports across your workshop in real time.',
                                style: TextStyle(
                                  fontSize: 15,
                                  height: 1.55,
                                  color: BeadLensTheme.textMuted,
                                ),
                              ),
                            ),
                            const SizedBox(height: 32),
                            const _FeatureHighlightRow(
                              icon: Icons.screen_rotation_alt_rounded,
                              title: 'Optical Level & Steadiness Guidance',
                              subtitle:
                                  'Real-time angle, motion stability, and lighting checks prior to capture.',
                            ),
                            const SizedBox(height: 14),
                            const _FeatureHighlightRow(
                              icon: Icons.crop_free_rounded,
                              title: 'Bounding-Box Review & NDT Impact',
                              subtitle:
                                  'Surface area coverage, rework comparison, and formatted engineering reports.',
                            ),
                            const SizedBox(height: 14),
                            const _FeatureHighlightRow(
                              icon: Icons.sync_rounded,
                              title: 'Synchronized Workshop Ledger',
                              subtitle:
                                  'Private cloud storage and live multi-device updates via join code.',
                            ),
                            const Spacer(),
                            const ModalityScopeBanner(compact: true),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Right sign-in panel.
            Expanded(
              flex: 9,
              child: Container(
                color: BeadLensTheme.canvas,
                child: Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(40),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 400),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            'Inspector Sign In',
                            style: BeadLensTheme.display(size: 30),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            'Access your workshop inspection ledger or create a new bay workspace.',
                            style: TextStyle(
                              fontSize: 13.5,
                              color: BeadLensTheme.textMuted,
                            ),
                          ),
                          const SizedBox(height: 22),
                          _SignInCard(),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    }

    // Mobile layout.
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      const BeadLensLogo(size: 46),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'BEADLENS',
                              style: BeadLensTheme.mono(
                                size: 20,
                                weight: FontWeight.w700,
                                letterSpacing: 1.8,
                              ),
                            ),
                            const Text(
                              'Visual Surface Weld Screening',
                              style: TextStyle(
                                color: BeadLensTheme.textMuted,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  const ModalityScopeBanner(compact: true),
                  const SizedBox(height: 20),
                  _SignInCard(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SignInCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: BeadLensTheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: BeadLensTheme.border),
        boxShadow: BeadLensTheme.cardShadow,
      ),
      child: SignInWidget(
        client: client,
        onAuthenticated: () {},
        onError: (error) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Sign-in failed: $error'),
              backgroundColor: BeadLensTheme.failRed,
            ),
          );
        },
      ),
    );
  }
}

class _FeatureHighlightRow extends StatelessWidget {
  const _FeatureHighlightRow({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: BeadLensTheme.surface,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: BeadLensTheme.border),
          ),
          child: Icon(icon, size: 17, color: BeadLensTheme.arcAmber),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  color: BeadLensTheme.textPrimary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 12.5,
                  height: 1.35,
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

class _WorkshopOnboardingView extends ConsumerStatefulWidget {
  const _WorkshopOnboardingView();

  @override
  ConsumerState<_WorkshopOnboardingView> createState() =>
      _WorkshopOnboardingViewState();
}

class _WorkshopOnboardingViewState
    extends ConsumerState<_WorkshopOnboardingView> {
  bool _isCreateMode = true;
  bool _submitting = false;
  String? _errorText;

  final _displayNameCtrl = TextEditingController();
  final _workshopNameCtrl = TextEditingController();
  final _joinCodeCtrl = TextEditingController();

  @override
  void dispose() {
    _displayNameCtrl.dispose();
    _workshopNameCtrl.dispose();
    _joinCodeCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() {
      _errorText = null;
      _submitting = true;
    });

    try {
      final notifier = ref.read(workshopProvider.notifier);
      if (_isCreateMode) {
        await notifier.createWorkshop(
          workshopName: _workshopNameCtrl.text,
          displayName: _displayNameCtrl.text,
        );
      } else {
        await notifier.joinWorkshop(
          joinCode: _joinCodeCtrl.text,
          displayName: _displayNameCtrl.text,
        );
      }
    } on InspectionException catch (e) {
      if (mounted) {
        setState(() => _errorText = e.message);
      }
    } catch (e) {
      if (mounted) {
        setState(() => _errorText = '$e');
      }
    } finally {
      if (mounted) {
        setState(() => _submitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const BeadLensLogo(size: 30),
            const SizedBox(width: 10),
            const Text('WORKSHOP SETUP'),
          ],
        ),
        actions: [
          TextButton.icon(
            onPressed: _submitting
                ? null
                : () => ref.read(workshopProvider.notifier).signOut(),
            icon: const Icon(Icons.logout_rounded, size: 18),
            label: const Text('Sign Out'),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Container(
                padding: const EdgeInsets.all(26),
                decoration: BoxDecoration(
                  color: BeadLensTheme.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: BeadLensTheme.border),
                  boxShadow: BeadLensTheme.cardShadow,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Connect to a Workshop Ledger',
                      style: BeadLensTheme.display(size: 26),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'All weld inspections, photos, and reports are shared privately with members of your workshop.',
                      style: TextStyle(
                        color: BeadLensTheme.textMuted,
                        fontSize: 13.5,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 20),
                    SegmentedButton<bool>(
                      segments: const [
                        ButtonSegment(
                          value: true,
                          label: Text('Create New'),
                          icon: Icon(Icons.add_business_outlined, size: 18),
                        ),
                        ButtonSegment(
                          value: false,
                          label: Text('Join by Code'),
                          icon: Icon(Icons.group_add_outlined, size: 18),
                        ),
                      ],
                      selected: {_isCreateMode},
                      onSelectionChanged: _submitting
                          ? null
                          : (sel) => setState(() {
                              _isCreateMode = sel.first;
                              _errorText = null;
                            }),
                    ),
                    const SizedBox(height: 20),
                    TextField(
                      controller: _displayNameCtrl,
                      enabled: !_submitting,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        labelText: 'Inspector Name',
                        hintText: 'e.g. Shivam A.',
                      ),
                    ),
                    const SizedBox(height: 14),
                    if (_isCreateMode)
                      TextField(
                        controller: _workshopNameCtrl,
                        enabled: !_submitting,
                        textInputAction: TextInputAction.done,
                        onSubmitted: (_) => _submit(),
                        decoration: const InputDecoration(
                          labelText: 'Workshop / Bay Name',
                          hintText: 'e.g. Bay 4 Structural Fab',
                        ),
                      )
                    else
                      TextField(
                        controller: _joinCodeCtrl,
                        enabled: !_submitting,
                        textCapitalization: TextCapitalization.characters,
                        style: BeadLensTheme.mono(
                          size: 15,
                          weight: FontWeight.w700,
                          letterSpacing: 2.0,
                        ),
                        textInputAction: TextInputAction.done,
                        onSubmitted: (_) => _submit(),
                        decoration: const InputDecoration(
                          labelText: '6-Character Join Code',
                          hintText: 'K7M9P2',
                        ),
                      ),
                    if (_errorText != null) ...[
                      const SizedBox(height: 14),
                      Container(
                        padding: const EdgeInsets.all(11),
                        decoration: BoxDecoration(
                          color: BeadLensTheme.failRed.withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: BeadLensTheme.failRed.withValues(
                              alpha: 0.35,
                            ),
                          ),
                        ),
                        child: Text(
                          _errorText!,
                          style: const TextStyle(
                            color: BeadLensTheme.failRed,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                    const SizedBox(height: 22),
                    ElevatedButton(
                      onPressed: _submitting ? null : _submit,
                      child: _submitting
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : Text(
                              _isCreateMode
                                  ? 'Create Workshop'
                                  : 'Join Workshop',
                            ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _WorkshopReadyPreview extends ConsumerWidget {
  const _WorkshopReadyPreview({required this.contextData});

  final WorkshopContext contextData;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: Text(contextData.workshop.name.toUpperCase()),
        actions: [
          IconButton(
            tooltip: 'Sign out',
            onPressed: () => ref.read(workshopProvider.notifier).signOut(),
            icon: const Icon(Icons.logout_rounded),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Signed in as ${contextData.profile.displayName} (${contextData.profile.role.name})',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Workshop Join Code: ${contextData.workshop.joinCode}',
                  style: BeadLensTheme.mono(
                    size: 15,
                    color: BeadLensTheme.arcAmber,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Members (${contextData.members.length}): ${contextData.members.map((m) => m.displayName).join(', ')}',
                  style: const TextStyle(color: BeadLensTheme.textMuted),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
