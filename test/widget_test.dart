import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:library_project/app/providers/language_provider.dart';
import 'package:library_project/app/providers/theme_provider.dart';
import 'package:library_project/features/books/providers/book_catalog_provider.dart';
import 'package:library_project/features/auth/presentation/pages/welcome_page.dart';
import 'package:library_project/main.dart';

void main() {
  testWidgets('Welcome page renders as the app entry screen', (tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => LanguageProvider()),
          ChangeNotifierProvider(create: (_) => ThemeProvider()),
          ChangeNotifierProvider(
            create: (_) => BookCatalogProvider(source: BookCatalogSource.mock),
          ),
        ],
        child: const LibraryApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(WelcomePage), findsOneWidget);
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
