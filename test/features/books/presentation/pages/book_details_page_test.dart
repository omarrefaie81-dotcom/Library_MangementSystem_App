import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:library_project/features/books/models/book_catalog_item.dart';
import 'package:library_project/features/books/presentation/pages/book_details_page.dart';
import 'package:library_project/generated/app_localizations.dart';

void main() {
  testWidgets('details page displays the selected book data', (tester) async {
    const book = BookCatalogItem(
      id: 'pragmatic-programmer',
      title: 'The Pragmatic Programmer',
      author: 'David Thomas and Andrew Hunt',
      category: 'Software Engineering',
      quantity: 3,
      price: 44.99,
      description: 'A practical programming book.',
      rating: 4.8,
    );

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const BookDetailsPage(book: book),
      ),
    );

    expect(find.text(book.title), findsOneWidget);
    expect(find.text(book.author), findsOneWidget);
    expect(find.text(book.category), findsOneWidget);
    expect(find.text('\$44.99'), findsOneWidget);
    expect(find.text('3'), findsOneWidget);
    expect(find.text(book.description), findsOneWidget);
    expect(find.text('4.8'), findsOneWidget);
    expect(find.text('Available'), findsOneWidget);
  });

  testWidgets('details page omits missing category and description', (
    tester,
  ) async {
    const book = BookCatalogItem(
      id: 'incomplete-book',
      title: '',
      author: '',
      category: '   ',
      quantity: 0,
      price: 0,
      description: ' ',
    );

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const BookDetailsPage(book: book),
      ),
    );

    expect(find.text('Category'), findsNothing);
    expect(find.text('Description'), findsNothing);
    expect(find.text('Price'), findsOneWidget);
    expect(find.text('\$0.00'), findsOneWidget);
    expect(find.text('Rating'), findsNothing);
    expect(find.byIcon(Icons.menu_book_rounded), findsOneWidget);
  });

  testWidgets('price uses the same US dollar format in Arabic', (tester) async {
    const book = BookCatalogItem(
      id: 'arabic-price-book',
      title: 'Book',
      author: 'Author',
      category: 'Fiction',
      quantity: 1,
      price: 15,
      description: '',
    );

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('ar'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const BookDetailsPage(book: book),
      ),
    );

    expect(find.text('السعر'), findsOneWidget);
    expect(find.text('\$15.00'), findsOneWidget);
  });
}
