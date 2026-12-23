import 'dart:async';

import 'package:cu_conquist_client/cu_conquist_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../../client.dart';
import '../../core/app_theme.dart';
import '../../providers/inspection_provider.dart';
import '../../providers/workshop_provider.dart';
import '../../widgets/beadlens_logo.dart';
import '../capture/guided_capture_screen.dart';
import '../inspection/inspection_detail_screen.dart';
import '../ledger/ledger_screen.dart';
import '../ledger/summary_team_screen.dart';

/// Responsive application shell: sidebar rail on desktop web, bottom bar on mobile.
class MainShell extends ConsumerStatefulWidget {
  const MainShell({super.key, required this.workshop});

  final WorkshopContext workshop;

  @override
  ConsumerState<MainShell> createState() => _MainShellState();
}

class _MainShellState extends ConsumerState<MainShell> {
  int _tabIndex = 0;
  StreamSubscription<WorkshopEvent>? _streamSub;
  Timer? _reconnectTimer;
  bool _disposed = false;
  bool _liveConnected = false;

  @override
  void initState() {
    super.initState();
    _subscribeWorkshopStream();
  }

  @override
  void dispose() {
    _disposed = true;
    _reconnectTimer?.cancel();
    _streamSub?.cancel();
    super.dispose();
  }

  void _subscribeWorkshopStream() {
    _streamSub?.cancel();
    if (mounted) {
      setState(() => _liveConnected = true);
    }
    _streamSub = client.inspection.watchWorkshopUpdates().listen(
      (_) {
        if (!mounted) return;
        ref.invalidate(inspectionsProvider);
        ref.invalidate(workshopSummaryProvider);
      },
      onError: (_) {
        if (mounted) setState(() => _liveConnected = false);
        _scheduleReconnect();
      },
      onDone: () {
        if (mounted) setState(() => _liveConnected = false);
        _scheduleReconnect();
      },
    );
  }

  void _scheduleReconnect() {
    if (_disposed) return;
    _reconnectTimer?.cancel();
    _reconnectTimer = Timer(const Duration(seconds: 5), () {
      if (!_disposed && client.auth.isAuthenticated) {
        _subscribeWorkshopStream();
      }
    });
  }

  void _openCapture() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => GuidedCaptureScreen(
          onInspectionCreated: _openDetail,
        ),
      ),
    );
  }

  void _openDetail(InspectionDetail detail) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => InspectionDetailScreen(initialDetail: detail),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop =
        MediaQuery.of(context).size.width >= BeadLensTheme.desktopBreakpoint;

    final body = IndexedStack(
      index: _tabIndex,
      children: [
        LedgerScreen(
          workshop: widget.workshop,
          liveConnected: _liveConnected,
          onStartCapture: _openCapture,
          onOpenDetail: _openDetail,
        ),
        SummaryTeamScreen(workshop: widget.workshop),
      ],
    );

    if (isDesktop) {
      return Scaffold(
        body: Row(
          children: [
            _DesktopSidebar(
              workshop: widget.workshop,
              tabIndex: _tabIndex,
              liveConnected: _liveConnected,
              onSelectTab: (idx) => setState(() => _tabIndex = idx),
              onNewInspection: _openCapture,
              onSignOut: () => ref.read(workshopProvider.notifier).signOut(),
            ),
            Expanded(child: body),
          ],
        ),
      );
    }

    return Scaffold(
      body: body,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openCapture,
        elevation: 2,
        backgroundColor: BeadLensTheme.arcAmber,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.center_focus_strong_rounded, size: 20),
        label: const Text(
          'INSPECT',
          style: TextStyle(fontWeight: FontWeight.w700, letterSpacing: 0.7),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: BeadLensTheme.border)),
        ),
        child: NavigationBar(
          selectedIndex: _tabIndex,
          height: 64,
          backgroundColor: BeadLensTheme.surface,
          surfaceTintColor: Colors.transparent,
          indicatorColor: BeadLensTheme.arcAmberSoft,
          onDestinationSelected: (idx) => setState(() => _tabIndex = idx),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.list_alt_outlined),
              selectedIcon: Icon(
                Icons.list_alt_rounded,
                color: BeadLensTheme.arcAmber,
              ),
              label: 'Ledger',
            ),
            NavigationDestination(
              icon: Icon(Icons.analytics_outlined),
              selectedIcon: Icon(
                Icons.analytics_rounded,
                color: BeadLensTheme.arcAmber,
              ),
              label: 'Summary',
            ),
          ],
        ),
      ),
    );
  }
}

class _DesktopSidebar extends StatelessWidget {
  const _DesktopSidebar({
    required this.workshop,
    required this.tabIndex,
    required this.liveConnected,
    required this.onSelectTab,
    required this.onNewInspection,
    required this.onSignOut,
  });

  final WorkshopContext workshop;
  final int tabIndex;
  final bool liveConnected;
  final ValueChanged<int> onSelectTab;
  final VoidCallback onNewInspection;
  final VoidCallback onSignOut;

  @override
  Widget build(BuildContext context) {
    final initials = _initials(workshop.profile.displayName);

    return Container(
      width: 248,
      decoration: const BoxDecoration(
        color: BeadLensTheme.surface,
        border: Border(right: BorderSide(color: BeadLensTheme.border)),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  const BeadLensLogo(size: 36),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'BEADLENS',
                          style: BeadLensTheme.mono(
                            size: 14,
                            weight: FontWeight.w700,
                            letterSpacing: 1.6,
                          ),
                        ),
                        const Text(
                          'Inspection Ledger',
                          style: TextStyle(
                            fontSize: 11.5,
                            color: BeadLensTheme.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              ElevatedButton.icon(
                onPressed: onNewInspection,
                icon: const Icon(Icons.center_focus_strong_rounded, size: 18),
                label: const Text('New Inspection'),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  'WORKSPACE',
                  style: BeadLensTheme.mono(
                    size: 10,
                    weight: FontWeight.w700,
                    color: BeadLensTheme.textMuted,
                    letterSpacing: 1.0,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              _SidebarNavItem(
                icon: Icons.list_alt_rounded,
                label: 'Inspection Ledger',
                selected: tabIndex == 0,
                onTap: () => onSelectTab(0),
              ),
              const SizedBox(height: 4),
              _SidebarNavItem(
                icon: Icons.analytics_outlined,
                label: 'Summary & Team',
                selected: tabIndex == 1,
                onTap: () => onSelectTab(1),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: BeadLensTheme.canvas,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: BeadLensTheme.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 7,
                          height: 7,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: liveConnected
                                ? BeadLensTheme.passGreen
                                : BeadLensTheme.arcAmber,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          liveConnected ? 'Live sync active' : 'Reconnecting…',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: liveConnected
                                ? BeadLensTheme.passGreen
                                : BeadLensTheme.arcAmber,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      workshop.workshop.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    InkWell(
                      borderRadius: BorderRadius.circular(6),
                      onTap: () {
                        Clipboard.setData(
                          ClipboardData(text: workshop.workshop.joinCode),
                        );
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Workshop join code copied.'),
                          ),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 2),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'CODE ${workshop.workshop.joinCode}',
                              style: BeadLensTheme.mono(
                                size: 11,
                                weight: FontWeight.w700,
                                color: BeadLensTheme.arcAmber,
                              ),
                            ),
                            const SizedBox(width: 5),
                            const Icon(
                              Icons.copy_rounded,
                              size: 13,
                              color: BeadLensTheme.textMuted,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  CircleAvatar(
                    radius: 16,
                    backgroundColor: BeadLensTheme.surfaceElevated,
                    child: Text(
                      initials,
                      style: BeadLensTheme.mono(
                        size: 11,
                        weight: FontWeight.w700,
                        color: BeadLensTheme.textPrimary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          workshop.profile.displayName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          workshop.profile.role.name.toUpperCase(),
                          style: BeadLensTheme.mono(
                            size: 9.5,
                            color: BeadLensTheme.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'Sign out',
                    onPressed: onSignOut,
                    iconSize: 18,
                    icon: const Icon(
                      Icons.logout_rounded,
                      color: BeadLensTheme.textMuted,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  static String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return 'IN';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }
}

class _SidebarNavItem extends StatelessWidget {
  const _SidebarNavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? BeadLensTheme.arcAmberSoft : Colors.transparent,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            children: [
              Icon(
                icon,
                size: 19,
                color: selected
                    ? BeadLensTheme.arcAmber
                    : BeadLensTheme.textMuted,
              ),
              const SizedBox(width: 10),
              Text(
                label,
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  color: selected
                      ? BeadLensTheme.arcAmber
                      : BeadLensTheme.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
