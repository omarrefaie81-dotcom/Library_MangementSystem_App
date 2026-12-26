import '../../models/book_catalog_item.dart';

class MockBooksData {
  static const List<String> homeFeaturedBookIds = [
    'clean-code',
    'pragmatic-programmer',
    'atomic-habits',
    'the-hobbit',
  ];

  static const List<String> homeCuratedBookIds = [
    'rich-dad-poor-dad',
    'the-alchemist',
    'deep-work',
    '1984',
    'thinking-fast-and-slow',
    'to-kill-a-mockingbird',
    'seven-habits',
    'educated',
  ];

  static const List<BookCatalogItem> books = [
    BookCatalogItem(
      id: 'clean-code',
      title: 'Clean Code',
      author: 'Robert C. Martin',
      category: 'Software Engineering',
      quantity: 4,
      price: 39.99,
      description:
          'A practical guide to writing readable, maintainable software and improving code quality through disciplined techniques.',
      coverUrl: 'https://covers.openlibrary.org/b/isbn/9780132350884-L.jpg',
      rating: 4.7,
    ),
    BookCatalogItem(
      id: 'pragmatic-programmer',
      title: 'The Pragmatic Programmer',
      author: 'David Thomas and Andrew Hunt',
      category: 'Software Engineering',
      quantity: 3,
      price: 44.99,
      description:
          'Advice and techniques for becoming a more effective programmer and building adaptable software.',
      coverUrl: 'https://covers.openlibrary.org/b/id/10143650-L.jpg',
      rating: 4.8,
    ),
    BookCatalogItem(
      id: 'atomic-habits',
      title: 'Atomic Habits',
      author: 'James Clear',
      category: 'Personal Development',
      quantity: 6,
      price: 18.99,
      description:
          'A practical framework for building helpful habits, changing routines, and making gradual improvements.',
      coverUrl: 'https://covers.openlibrary.org/b/isbn/9780735211292-L.jpg',
      rating: 4.8,
    ),
    BookCatalogItem(
      id: 'rich-dad-poor-dad',
      title: 'Rich Dad Poor Dad',
      author: 'Robert T. Kiyosaki',
      category: 'Finance',
      quantity: 2,
      price: 16.99,
      description:
          'A personal finance book about financial education, assets, and differing approaches to money.',
      coverUrl: 'https://covers.openlibrary.org/b/isbn/9781612680194-L.jpg',
      rating: 4.5,
    ),
    BookCatalogItem(
      id: 'the-alchemist',
      title: 'The Alchemist',
      author: 'Paulo Coelho',
      category: 'Fiction',
      quantity: 5,
      price: 15.99,
      description:
          'A philosophical novel following a young shepherd on a journey in search of a meaningful personal goal.',
      coverUrl: 'https://covers.openlibrary.org/b/isbn/9780062315007-L.jpg',
      rating: 4.6,
    ),
    BookCatalogItem(
      id: 'deep-work',
      title: 'Deep Work',
      author: 'Cal Newport',
      category: 'Productivity',
      quantity: 3,
      price: 17.99,
      description:
          'A guide to focused work and reducing distractions in order to produce valuable, demanding work.',
      coverUrl: 'https://covers.openlibrary.org/b/isbn/9781455586691-L.jpg',
      rating: 4.5,
    ),
    BookCatalogItem(
      id: '1984',
      title: '1984',
      author: 'George Orwell',
      category: 'Fiction',
      quantity: 0,
      price: 12.99,
      description:
          'A dystopian novel about surveillance, political power, and the control of information.',
      coverUrl: 'https://covers.openlibrary.org/b/isbn/9780451524935-L.jpg',
      rating: 4.6,
    ),
    BookCatalogItem(
      id: 'thinking-fast-and-slow',
      title: 'Thinking, Fast and Slow',
      author: 'Daniel Kahneman',
      category: 'Psychology',
      quantity: 2,
      price: 19.99,
      description:
          'An introduction to two modes of thought and how they shape judgment and decision-making.',
      coverUrl: 'https://covers.openlibrary.org/b/isbn/9780374533557-L.jpg',
      rating: 4.4,
    ),
    BookCatalogItem(
      id: 'to-kill-a-mockingbird',
      title: 'To Kill a Mockingbird',
      author: 'Harper Lee',
      category: 'Fiction',
      quantity: 4,
      price: 14.99,
      description:
          'A novel exploring justice and childhood through events in a small Alabama town.',
      coverUrl: 'https://covers.openlibrary.org/b/isbn/9780061120084-L.jpg',
      rating: 4.7,
    ),
    BookCatalogItem(
      id: 'seven-habits',
      title: 'The 7 Habits of Highly Effective People',
      author: 'Stephen R. Covey',
      category: 'Personal Development',
      quantity: 3,
      price: 18.99,
      description:
          'A personal and professional effectiveness framework focused on principles and deliberate habits.',
      coverUrl: 'https://covers.openlibrary.org/b/isbn/9781982137274-L.jpg',
      rating: 4.5,
    ),
    BookCatalogItem(
      id: 'the-hobbit',
      title: 'The Hobbit',
      author: 'J. R. R. Tolkien',
      category: 'Fantasy',
      quantity: 2,
      price: 15.99,
      description:
          'A fantasy adventure about a home-loving hobbit drawn into a journey with a company of dwarves.',
      coverUrl: 'https://covers.openlibrary.org/b/isbn/9780547928227-L.jpg',
      rating: 4.8,
    ),
    BookCatalogItem(
      id: 'educated',
      title: 'Educated',
      author: 'Tara Westover',
      category: 'Memoir',
      quantity: 1,
      price: 17.99,
      description:
          'A memoir about education, family, and finding a path beyond a restrictive upbringing.',
      coverUrl: 'https://covers.openlibrary.org/b/id/8314077-L.jpg',
      rating: 4.6,
    ),
  ];
}
