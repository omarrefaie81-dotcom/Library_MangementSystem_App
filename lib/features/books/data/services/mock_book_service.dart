import '../../models/book_catalog_item.dart';
import '../mock/mock_books_data.dart';

/// Keeps temporary sample data behind the same service boundary as the API.
class MockBookService {
  Future<List<BookCatalogItem>> getBooks() async => MockBooksData.books;
}
