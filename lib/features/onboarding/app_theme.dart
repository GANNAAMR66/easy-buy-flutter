import 'package:flutter/material.dart';

final themeMode = ValueNotifier(ThemeMode.system);

LinearGradient appGradient(BuildContext context) {
  final isDark = Theme.of(context).brightness == Brightness.dark;

  return LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: isDark
        ? const [Color(0xFF3A231C), Color(0xFF171412), Color(0xFF442A22)]
        : const [Color(0xFFFFE3D3), Color(0xFFFAF7F2), Color(0xFFF6C7B3)],
  );
}