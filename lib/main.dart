import 'core/auth/auth_session.dart';
import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'features/onboarding/splash_screen.dart';

void main() {
  runApp(const KovaApp());
}

class KovaApp extends StatelessWidget {
  const KovaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
  valueListenable: AuthSession.instance.themeMode,
  builder: (_, mode, __) => MaterialApp(
    title: 'KOVA',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      home: const SplashScreen(),
    themeMode: mode,
  ),
);
  }
}


