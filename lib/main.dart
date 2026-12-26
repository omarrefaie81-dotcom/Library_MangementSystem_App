import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'app/theme/app_theme.dart';
import 'app/providers/language_provider.dart';
import 'app/providers/theme_provider.dart';
import 'features/books/providers/book_catalog_provider.dart';
import 'features/auth/presentation/pages/welcome_page.dart';
import 'generated/app_localizations.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final languageProvider = LanguageProvider();
  await languageProvider.loadSavedLanguage();

  final themeProvider = ThemeProvider();
  await themeProvider.loadSavedTheme();

  // The source is selected explicitly so switching to the confirmed API later
  // does not silently continue using sample books.
  final bookCatalogProvider = BookCatalogProvider(
    source: BookCatalogSource.mock,
  );
  await bookCatalogProvider.loadCatalog();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<LanguageProvider>.value(value: languageProvider),
        ChangeNotifierProvider<ThemeProvider>.value(value: themeProvider),
        ChangeNotifierProvider<BookCatalogProvider>.value(
          value: bookCatalogProvider,
        ),
      ],
      child: const LibraryApp(),
    ),
  );
}

class LibraryApp extends StatelessWidget {
  const LibraryApp({super.key});

  @override
  Widget build(BuildContext context) {
    final languageProvider = context.watch<LanguageProvider>();
    final themeProvider = context.watch<ThemeProvider>();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,
      theme: AppTheme.lightTheme(languageProvider.locale),
      darkTheme: AppTheme.darkTheme(languageProvider.locale),
      themeMode: themeProvider.themeMode,
      locale: languageProvider.locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      home: const WelcomePage(),
    );
  }
}
