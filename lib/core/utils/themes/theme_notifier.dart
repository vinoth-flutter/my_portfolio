import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';

final themeModeProvider = StateNotifierProvider<ThemeNotifier, ThemeMode>(
  (ref) => ThemeNotifier(),
);

class ThemeNotifier extends StateNotifier<ThemeMode> {
  ThemeNotifier() : super(ThemeMode.system);

  void toggleTheme(int index) {
    if (index == 0) {
      state = ThemeMode.dark;
    } else {
      state = ThemeMode.light;
    }
  }

  void setSystem() {
    state = ThemeMode.system;
  }
}
