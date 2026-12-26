import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  static const _preferenceKey = 'theme_mode';

  ThemeProvider({Future<String?> Function()? readSavedMode})
    : _readSavedMode = readSavedMode ?? _readSavedPreference;

  final Future<String?> Function() _readSavedMode;
  ThemeMode _themeMode = ThemeMode.light;

  ThemeMode get themeMode => _themeMode;

  Future<void> loadSavedTheme() async {
    try {
      final savedMode = await _readSavedMode();
      _themeMode = savedMode == 'dark' ? ThemeMode.dark : ThemeMode.light;
    } catch (error) {
      _themeMode = ThemeMode.light;
      debugPrint(
        'Theme preference could not be read; using Light theme '
        '(${error.runtimeType}).',
      );
    }
    notifyListeners();
  }

  static Future<String?> _readSavedPreference() async {
    final preferences = await SharedPreferences.getInstance();
    return preferences.getString(_preferenceKey);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    if (mode != ThemeMode.light && mode != ThemeMode.dark) {
      throw ArgumentError.value(
        mode,
        'mode',
        'Only light and dark are supported.',
      );
    }

    final preferences = await SharedPreferences.getInstance();
    final saved = await preferences.setString(
      _preferenceKey,
      mode == ThemeMode.dark ? 'dark' : 'light',
    );
    if (!saved) {
      throw StateError('The selected theme could not be saved.');
    }

    _themeMode = mode;
    notifyListeners();
  }
}
