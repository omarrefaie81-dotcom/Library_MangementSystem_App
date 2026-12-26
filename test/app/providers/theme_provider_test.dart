import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:library_project/app/providers/theme_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('selected theme is saved and restored', () async {
    final provider = ThemeProvider();
    await provider.setThemeMode(ThemeMode.dark);

    final restoredProvider = ThemeProvider();
    await restoredProvider.loadSavedTheme();

    expect(restoredProvider.themeMode, ThemeMode.dark);
  });

  test('theme storage read failure keeps the default light theme', () async {
    final provider = ThemeProvider(
      readSavedMode: () async => throw StateError('preferences unavailable'),
    );

    await expectLater(provider.loadSavedTheme(), completes);

    expect(provider.themeMode, ThemeMode.light);
  });
}
