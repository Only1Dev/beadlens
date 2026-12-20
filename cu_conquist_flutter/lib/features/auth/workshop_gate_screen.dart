import 'package:cu_conquist_client/cu_conquist_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../../client.dart';
import '../../core/app_theme.dart';
import '../../providers/workshop_provider.dart';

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
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (err, _) => Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.cloud_off_rounded,
                  size: 44,
                  color: BeadLensTheme.failRed,
                ),
                const SizedBox(height: 12),
                Text(
                  'Could not load workshop',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  '$err',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: BeadLensTheme.textMuted),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () =>
                      ref.read(workshopProvider.notifier).refresh(),
                  child: const Text('Retry'),
                ),
              ],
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
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: BeadLensTheme.arcAmber.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: BeadLensTheme.arcAmber.withValues(
                              alpha: 0.4,
                            ),
                          ),
                        ),
                        child: const Icon(
                          Icons.center_focus_strong_rounded,
                          color: BeadLensTheme.arcAmber,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'BEADLENS',
                              style: BeadLensTheme.mono(
                                size: 20,
                                weight: FontWeight.w700,
                                letterSpacing: 1.4,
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
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: BeadLensTheme.surface,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: BeadLensTheme.border),
                    ),
                    child: const Row(
                      children: [
                        Icon(
                          Icons.info_outline_rounded,
                          size: 18,
                          color: BeadLensTheme.infoBlue,
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'RGB surface screening only. Subsurface defects require RT/UT inspection.',
                            style: TextStyle(
                              fontSize: 12,
                              color: BeadLensTheme.textMuted,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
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
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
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
        title: const Text('WORKSHOP SETUP'),
        actions: [
          IconButton(
            tooltip: 'Sign out',
            onPressed: _submitting
                ? null
                : () => ref.read(workshopProvider.notifier).signOut(),
            icon: const Icon(Icons.logout_rounded),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        'Connect to a Workshop Ledger',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'All weld inspections and images are shared privately with members of your workshop.',
                        style: TextStyle(
                          color: BeadLensTheme.textMuted,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 18),
                      SegmentedButton<bool>(
                        segments: const [
                          ButtonSegment(
                            value: true,
                            label: Text('Create New'),
                            icon: Icon(Icons.add_business_outlined),
                          ),
                          ButtonSegment(
                            value: false,
                            label: Text('Join by Code'),
                            icon: Icon(Icons.group_add_outlined),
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
                      const SizedBox(height: 18),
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
                          textInputAction: TextInputAction.done,
                          onSubmitted: (_) => _submit(),
                          decoration: const InputDecoration(
                            labelText: '6-Character Join Code',
                            hintText: 'e.g. K7M9P2',
                          ),
                        ),
                      if (_errorText != null) ...[
                        const SizedBox(height: 14),
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: BeadLensTheme.failRed.withValues(
                              alpha: 0.14,
                            ),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: BeadLensTheme.failRed.withValues(
                                alpha: 0.4,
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
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: _submitting ? null : _submit,
                        child: _submitting
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Color(0xFF111418),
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
