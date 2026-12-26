import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:library_project/features/books/models/book_catalog_item.dart';
import 'package:library_project/features/books/providers/book_catalog_provider.dart';
import 'package:library_project/features/home/presentation/pages/home_page.dart';
import 'package:library_project/generated/app_localizations.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('Home shows loading state while the catalog loads', (
    tester,
  ) async {
    final provider = BookCatalogProvider(source: BookCatalogSource.mock)
      ..setLoading();

    await _pumpHome(tester, provider);

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('Home shows a localized catalog error', (tester) async {
    final provider = BookCatalogProvider(source: BookCatalogSource.mock)
      ..setError(StateError('technical detail'));

    await _pumpHome(tester, provider);

    expect(find.text('Could not load the catalog'), findsOneWidget);
    expect(
      find.text('Unable to load catalog data. Please try again.'),
      findsOneWidget,
    );
  });

  testWidgets('Home shows the empty catalog state', (tester) async {
    final provider = BookCatalogProvider(source: BookCatalogSource.mock)
      ..setCatalog([]);

    await _pumpHome(tester, provider);

    expect(find.text('No books available'), findsOneWidget);
    expect(find.text('The catalog is empty at the moment.'), findsOneWidget);
  });

  testWidgets('Home shows book sections when catalog loading succeeds', (
    tester,
  ) async {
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
      ]);

    await _pumpHome(tester, provider);

    expect(find.text('Clean Code'), findsOneWidget);
    expect(find.text('Curated picks'), findsOneWidget);
    await tester.drag(find.byType(CustomScrollView), const Offset(0, -1200));
    await tester.pump();
    expect(find.text('More books to explore'), findsOneWidget);
  });
}

Future<void> _pumpHome(
  WidgetTester tester,
  BookCatalogProvider provider,
) async {
  await tester.pumpWidget(
    ChangeNotifierProvider<BookCatalogProvider>.value(
      value: provider,
      child: MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const HomePage(),
      ),
    ),
  );
  await tester.pump();
}
