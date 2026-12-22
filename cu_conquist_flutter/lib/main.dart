// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'client.dart';
import 'core/app_theme.dart';
import 'features/auth/workshop_gate_screen.dart';
import 'features/shell/main_shell.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const ProviderScope(child: BeadLensApp()));
}

class BeadLensApp extends StatelessWidget {
  const BeadLensApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BeadLens',
      debugShowCheckedModeBanner: false,
      theme: BeadLensTheme.light(),
      home: WorkshopGateScreen(
        authenticatedBuilder: (_, workshop) => MainShell(workshop: workshop),
      ),
    );
  }
}
