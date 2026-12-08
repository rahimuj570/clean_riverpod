import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Holds the current [ThemeMode] (light / dark).
///
/// In `provider`, this would be a `ChangeNotifier` calling `notifyListeners()`.
/// In Riverpod, extending `Notifier<ThemeMode>` and assigning `state = ...`
/// automatically notifies every widget watching `themeModeProvider`.
class ThemeModeNotifier extends Notifier<ThemeMode> {
  @override
  ThemeMode build() => ThemeMode.light;

  void toggle() {
    state = state == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
  }
}

final themeModeProvider = NotifierProvider<ThemeModeNotifier, ThemeMode>(
  ThemeModeNotifier.new,
);
