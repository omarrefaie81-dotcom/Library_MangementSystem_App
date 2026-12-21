
import 'package:flutter/material.dart';
import 'app/theme/app_theme.dart';
import 'features/auth/presentation/pages/welcome_page.dart';

void main() {
  runApp(const LibraryApp());
}

class LibraryApp extends StatelessWidget {
  const LibraryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Library App',
      theme: AppTheme.lightTheme,
      home: const WelcomePage(),
    );
  }
}
