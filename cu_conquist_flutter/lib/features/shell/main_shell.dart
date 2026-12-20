import 'package:cu_conquist_client/cu_conquist_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../core/app_theme.dart';
import '../capture/guided_capture_screen.dart';
import '../inspection/inspection_detail_screen.dart';
import '../ledger/ledger_screen.dart';
import '../ledger/summary_team_screen.dart';

/// Main 3-destination industrial shell: Ledger, Capture, and Summary/Team.
class MainShell extends StatefulWidget {
  const MainShell({super.key, required this.workshop});

  final WorkshopContext workshop;

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _tabIndex = 0;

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
        foregroundColor: const Color(0xFF111418),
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
        indicatorColor: BeadLensTheme.arcAmber.withValues(alpha: 0.18),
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
