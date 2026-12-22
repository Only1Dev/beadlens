import 'dart:async';

import 'package:cu_conquist_client/cu_conquist_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../../client.dart';
import '../../core/app_theme.dart';
import '../../providers/inspection_provider.dart';
import '../capture/guided_capture_screen.dart';
import '../inspection/inspection_detail_screen.dart';
import '../ledger/ledger_screen.dart';
import '../ledger/summary_team_screen.dart';

/// Main 3-destination industrial shell with live Serverpod workshop sync.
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
    _streamSub = client.inspection.watchWorkshopUpdates().listen(
      (_) {
        if (!mounted) return;
        ref.invalidate(inspectionsProvider);
        ref.invalidate(workshopSummaryProvider);
      },
      onError: (_) => _scheduleReconnect(),
      onDone: _scheduleReconnect,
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
    return Scaffold(
      body: IndexedStack(
        index: _tabIndex,
        children: [
          LedgerScreen(
            workshop: widget.workshop,
            onStartCapture: _openCapture,
            onOpenDetail: _openDetail,
          ),
          SummaryTeamScreen(workshop: widget.workshop),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openCapture,
        backgroundColor: BeadLensTheme.arcAmber,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.center_focus_strong_rounded),
        label: const Text(
          'INSPECT',
          style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 0.6),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tabIndex,
        backgroundColor: BeadLensTheme.surface,
        surfaceTintColor: Colors.transparent,
        indicatorColor: BeadLensTheme.arcAmber.withValues(alpha: 0.14),
        onDestinationSelected: (idx) => setState(() => _tabIndex = idx),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.list_alt_outlined),
            selectedIcon: Icon(Icons.list_alt_rounded),
            label: 'Ledger',
          ),
          NavigationDestination(
            icon: Icon(Icons.analytics_outlined),
            selectedIcon: Icon(Icons.analytics_rounded),
            label: 'Summary',
          ),
        ],
      ),
    );
  }
}
