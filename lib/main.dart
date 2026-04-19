import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:io';
import 'app.dart';
import 'presentation/screens/dashboard/desktop_dashboard.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Prüfe ob Desktop (Windows, macOS, Linux)
  final isDesktop = Platform.isWindows || Platform.isMacOS || Platform.isLinux;
  
  runApp(
    ProviderScope(
      child: isDesktop ? const DesktopApp() : const CalorieTrackApp(),
    ),
  );
}

/// Desktop-App mit Sidebar-Navigation
class DesktopApp extends StatelessWidget {
  const DesktopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CalorieTrack',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF10B981),
          surface: Color(0xFF1E293B),
          background: Color(0xFF0F172A),
        ),
      ),
      home: const DesktopDashboard(),
    );
  }
}
