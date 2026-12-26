import 'package:flutter/foundation.dart';

import '../data/mock/mock_books_data.dart';
import '../data/services/mock_book_service.dart';
import '../models/book_catalog_item.dart';

enum BookCatalogStatus { initial, loading, success, empty, error }

enum BookCatalogSource { mock, api }

enum BookCatalogError { apiNotConfigured, loadFailed }

/// Keeps catalog UI state separate from the screen.
///
/// The selected data source is explicit; switch to the confirmed API source
/// when its endpoint contract is available.
class BookCatalogProvider extends ChangeNotifier {
  BookCatalogProvider({
    bool apiPending = true,
    BookCatalogSource? source,
    MockBookService? mockBookService,
  }) : _source =
           source ??
           (apiPending ? BookCatalogSource.api : BookCatalogSource.mock),
       _mockBookService = mockBookService ?? MockBookService() {
    if (_source == BookCatalogSource.api) {
      _status = BookCatalogStatus.error;
      _error = BookCatalogError.apiNotConfigured;
    }
  }

  BookCatalogStatus _status = BookCatalogStatus.initial;
  BookCatalogError? _error;
  String _searchQuery = '';
  String _selectedCategory = '';
  List<BookCatalogItem> _catalog = [];
  final BookCatalogSource _source;
  final MockBookService _mockBookService;

  BookCatalogStatus get status => _status;
  BookCatalogSource get source => _source;
  BookCatalogError? get error => _error;
  String get searchQuery => _searchQuery;
  String get selectedCategory => _selectedCategory;
  List<BookCatalogItem> get catalog => List.unmodifiable(_catalog);

  List<String> get categories {
    final names = _catalog
        .map((book) => book.category.trim())
        .where((category) => category.isNotEmpty)
        .toSet()
        .toList();
    names.sort();
    return names;
  }

  List<BookCatalogItem> get filteredCatalog {
    final query = _searchQuery.trim().toLowerCase();
    final selectedCategory = _selectedCategory.trim().toLowerCase();

    return _catalog.where((book) {
      final category = book.category.trim().toLowerCase();
      final matchesSearch =
          query.isEmpty ||
          book.title.toLowerCase().contains(query) ||
          book.author.toLowerCase().contains(query) ||
          category.contains(query);
      final matchesCategory =
          selectedCategory.isEmpty || category == selectedCategory;
      return matchesSearch && matchesCategory;
    }).toList();
  }

  List<BookCatalogItem> get featuredBooks =>
      _booksInOrder(MockBooksData.homeFeaturedBookIds);

  List<BookCatalogItem> get popularBooks {
    final books = List<BookCatalogItem>.from(_catalog)
      ..sort((first, second) {
        return (second.rating ?? 0).compareTo(first.rating ?? 0);
      });
    return List.unmodifiable(books.take(4));
  }

  List<BookCatalogItem> get curatedBooks =>
      _booksInOrder(MockBooksData.homeCuratedBookIds);

  List<BookCatalogItem> _booksInOrder(List<String> ids) {
    final booksById = {for (final book in _catalog) book.id: book};
    return List.unmodifiable([for (final id in ids) ?booksById[id]]);
  }

  Future<void> loadCatalog() async {
    if (_source == BookCatalogSource.api) {
      setError(
        StateError('The Laravel catalog endpoint has not been confirmed yet.'),
        errorCode: BookCatalogError.apiNotConfigured,
      );
      return;
    }

    setLoading();
    try {
      setCatalog(await _mockBookService.getBooks());
    } catch (error) {
      setError(error);
    }
  }

  void setLoading() {
    _status = BookCatalogStatus.loading;
    _error = null;
    notifyListeners();
  }

  void setCatalog(List<BookCatalogItem> books) {
    _catalog = List<BookCatalogItem>.from(books);
    _error = null;

    if (_selectedCategory.isNotEmpty &&
        !categories.contains(_selectedCategory)) {
      _selectedCategory = '';
    }

    _status = _catalog.isEmpty
        ? BookCatalogStatus.empty
        : BookCatalogStatus.success;
    notifyListeners();
  }

  void setError(
    Object error, {
    BookCatalogError errorCode = BookCatalogError.loadFailed,
  }) {
    debugPrint('Book catalog load failed (${error.runtimeType}).');
    _error = errorCode;
    _status = BookCatalogStatus.error;
    notifyListeners();
  }

  void setSearchQuery(String value) {
    _searchQuery = value;
    notifyListeners();
  }

  void clearSearchQuery({bool notify = true}) {
    if (_searchQuery.isEmpty) return;

    _searchQuery = '';
    if (notify) notifyListeners();
  }

  void selectCategory(String category) {
    _selectedCategory = category.trim();
    notifyListeners();
  }

  void clearFilters() {
    _searchQuery = '';
    _selectedCategory = '';
    notifyListeners();
  }
}
