import 'package:flutter/material.dart';
import 'core/app_theme.dart';
import 'screens/lobby_screen.dart';

void main() {
  runApp(const TrybApp());
}

class TrybApp extends StatelessWidget {
  const TrybApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tryb Ludo',
      debugShowCheckedModeBanner: false, // Removes the 'Debug' sash
      theme: AppTheme.midnightTheme,     // Our custom dark theme
      home: const LobbyScreen(),         // Start at the lobby
    );
  }
}