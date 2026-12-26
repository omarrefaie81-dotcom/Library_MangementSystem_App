import 'package:flutter_test/flutter_test.dart';
import 'package:library_project/features/books/models/book_catalog_item.dart';
import 'package:library_project/features/books/providers/book_catalog_provider.dart';

void main() {
  test('provider starts in API pending error state', () {
    final provider = BookCatalogProvider();

    expect(provider.status, BookCatalogStatus.error);
    expect(provider.catalog, isEmpty);
  });

  test('search filters by title and author', () {
    final provider = BookCatalogProvider(apiPending: false);
    provider.setCatalog(const [
      BookCatalogItem(
        id: '1',
        title: 'Clean Code',
        author: 'Robert Martin',
        category: 'Programming',
        quantity: 1,
        price: 0,
        description: '',
      ),
      BookCatalogItem(
        id: '2',
        title: 'Atomic Habits',
        author: 'James Clear',
        category: 'Self Development',
        quantity: 1,
        price: 0,
        description: '',
      ),
    ]);

    provider.setSearchQuery('martin');
    expect(provider.filteredCatalog.map((book) => book.id), ['1']);

    provider.setSearchQuery('atomic');
    expect(provider.filteredCatalog.map((book) => book.id), ['2']);

    provider.setSearchQuery('self development');
    expect(provider.filteredCatalog.map((book) => book.id), ['2']);
  });

  test('explicit mock source loads the mock book catalog', () async {
    final provider = BookCatalogProvider(source: BookCatalogSource.mock);

    await provider.loadCatalog();

    expect(provider.status, BookCatalogStatus.success);
    expect(provider.catalog.length, greaterThanOrEqualTo(10));
    expect(provider.catalog.first.title, 'Clean Code');
  });

  test('category selection filters the catalog', () {
    final provider = BookCatalogProvider(apiPending: false);
    provider.setCatalog(const [
      BookCatalogItem(
        id: '1',
        title: 'Clean Code',
        author: 'Robert Martin',
        category: 'Programming',
        quantity: 1,
        price: 0,
        description: '',
      ),
      BookCatalogItem(
        id: '2',
        title: 'Atomic Habits',
        author: 'James Clear',
        category: 'Self Development',
        quantity: 1,
        price: 0,
        description: '',
      ),
    ]);

    provider.selectCategory('Programming');

    expect(provider.filteredCatalog.length, 1);
    expect(provider.filteredCatalog.first.id, '1');
  });

  test('category filtering ignores surrounding whitespace', () {
    final provider = BookCatalogProvider(apiPending: false);
    provider.setCatalog(const [
      BookCatalogItem(
        id: '1',
        title: 'Clean Code',
        author: 'Robert Martin',
        category: '  Programming  ',
        quantity: 1,
        price: 0,
        description: '',
      ),
    ]);

    expect(provider.categories, ['Programming']);
    provider.selectCategory(' Programming ');

    expect(provider.filteredCatalog.map((book) => book.id), ['1']);
  });

  test('Home sections use explicit curated mock book IDs', () {
    final provider = BookCatalogProvider(source: BookCatalogSource.mock);
    provider.setCatalog(const [
      BookCatalogItem(
        id: 'pragmatic-programmer',
        title: 'The Pragmatic Programmer',
        author: 'David Thomas and Andrew Hunt',
        category: 'Software Engineering',
        quantity: 1,
        price: 0,
        description: '',
      ),
      BookCatalogItem(
        id: 'educated',
        title: 'Educated',
        author: 'Tara Westover',
        category: 'Memoir',
        quantity: 1,
        price: 0,
        description: '',
      ),
      BookCatalogItem(
        id: 'other-book',
        title: 'Other Book',
        author: 'An Author',
        category: 'Fiction',
        quantity: 1,
        price: 0,
        description: '',
      ),
    ]);

    expect(provider.featuredBooks.map((book) => book.id), [
      'pragmatic-programmer',
    ]);
    expect(provider.curatedBooks.map((book) => book.id), ['educated']);
  });

  test('empty and loading states are handled', () {
    final provider = BookCatalogProvider(apiPending: false);

    provider.setLoading();
    expect(provider.status, BookCatalogStatus.loading);

    provider.setCatalog([]);
    expect(provider.status, BookCatalogStatus.empty);
  });

  test('unexpected errors use a safe user-facing message', () {
    final provider = BookCatalogProvider(apiPending: false);

    provider.setError(StateError('technical detail'));

    expect(provider.status, BookCatalogStatus.error);
    expect(provider.error, BookCatalogError.loadFailed);
  });
}
