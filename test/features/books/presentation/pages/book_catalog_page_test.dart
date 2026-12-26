import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:library_project/features/books/models/book_catalog_item.dart';
import 'package:library_project/features/books/presentation/pages/book_catalog_page.dart';
import 'package:library_project/features/books/presentation/pages/book_details_page.dart';
import 'package:library_project/features/books/providers/book_catalog_provider.dart';
import 'package:library_project/generated/app_localizations.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets(
    'search survives Details but clears when Catalog is left and reopened',
    (tester) async {
      final provider = BookCatalogProvider(source: BookCatalogSource.mock)
        ..setCatalog(const [
          BookCatalogItem(
            id: 'clean-code',
            title: 'Clean Code',
            author: 'Robert C. Martin',
            category: 'Software Engineering',
            quantity: 2,
            price: 39.99,
            description: 'A software book.',
          ),
          BookCatalogItem(
            id: 'atomic-habits',
            title: 'Atomic Habits',
            author: 'James Clear',
            category: 'Personal Development',
            quantity: 3,
            price: 18.99,
            description: 'A habits book.',
          ),
        ]);

      await tester.pumpWidget(
        ChangeNotifierProvider<BookCatalogProvider>.value(
          value: provider,
          child: MaterialApp(
            locale: const Locale('en'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Builder(
              builder: (context) => Scaffold(
                body: Center(
                  child: TextButton(
                    onPressed: () {
                      Navigator.push<void>(
                        context,
                        MaterialPageRoute<void>(
                          builder: (_) => const BookCatalogPage(),
                        ),
                      );
                    },
                    child: const Text('Open Catalog'),
                  ),
                ),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open Catalog'));
      await tester.pumpAndSettle();

      var searchField = tester.widget<TextField>(find.byType(TextField));
      await tester.enterText(find.byType(TextField), 'Robert C. Martin');
      await tester.pumpAndSettle();

      expect(provider.searchQuery, 'Robert C. Martin');
      expect(find.text('Clean Code'), findsOneWidget);
      expect(find.text('Atomic Habits'), findsNothing);

      await tester.tap(find.text('Clean Code'));
      await tester.pumpAndSettle();

      expect(find.byType(BookDetailsPage), findsOneWidget);
      expect(provider.searchQuery, 'Robert C. Martin');

      await tester.pageBack();
      await tester.pumpAndSettle();

      searchField = tester.widget<TextField>(find.byType(TextField));
      expect(searchField.controller!.text, 'Robert C. Martin');
      expect(provider.searchQuery, 'Robert C. Martin');

      await tester.pageBack();
      await tester.pumpAndSettle();

      expect(provider.searchQuery, isEmpty);

      await tester.tap(find.text('Open Catalog'));
      await tester.pumpAndSettle();

      searchField = tester.widget<TextField>(find.byType(TextField));
      expect(searchField.controller!.text, isEmpty);
      expect(provider.filteredCatalog, hasLength(2));
      expect(find.text('Clean Code'), findsOneWidget);
      expect(find.text('Atomic Habits'), findsOneWidget);
    },
  );
}
