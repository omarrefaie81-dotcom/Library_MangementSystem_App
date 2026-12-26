// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class BookCatalogItem {
  const BookCatalogItem({
    required this.id,
    required this.title,
    required this.author,
    required this.category,
    required this.quantity,
    required this.price,
    required this.description,
    this.coverUrl,
    this.rating,
  });

  final String id;
  final String title;
  final String author;
  final String category;
  final int quantity;
  final double price;
  final String description;
  final String? coverUrl;
  final double? rating;

  bool get isAvailable => quantity > 0;

  BookCatalogItem copyWith({
    String? id,
    String? title,
    String? author,
    String? category,
    int? quantity,
    double? price,
    String? description,
    String? coverUrl,
    double? rating,
  }) {
    return BookCatalogItem(
      id: id ?? this.id,
      title: title ?? this.title,
      author: author ?? this.author,
      category: category ?? this.category,
      quantity: quantity ?? this.quantity,
      price: price ?? this.price,
      description: description ?? this.description,
      coverUrl: coverUrl ?? this.coverUrl,
      rating: rating ?? this.rating,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'title': title,
      'author': author,
      'category': category,
      'quantity': quantity,
      'price': price,
      'description': description,
      'coverUrl': coverUrl,
      'rating': rating,
    };
  }

  factory BookCatalogItem.fromMap(Map<String, dynamic> map) {
    return BookCatalogItem(
      id: map['id'].toString(),
      title: map['title'] as String,
      author: map['author'] as String,
      category: map['category'] as String,
      quantity: (map['quantity'] as num).toInt(),
      price: (map['price'] as num).toDouble(),
      description: map['description'] as String,
      coverUrl: map['coverUrl'] as String?,
      rating: map['rating'] != null ? (map['rating'] as num).toDouble() : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory BookCatalogItem.fromJson(String source) =>
      BookCatalogItem.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'BookCatalogItem(id: $id, title: $title, author: $author, category: $category, quantity: $quantity, price: $price, description: $description, coverUrl: $coverUrl, rating: $rating)';
  }

  @override
  bool operator ==(covariant BookCatalogItem other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.title == title &&
        other.author == author &&
        other.category == category &&
        other.quantity == quantity &&
        other.price == price &&
        other.description == description &&
        other.coverUrl == coverUrl &&
        other.rating == rating;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        title.hashCode ^
        author.hashCode ^
        category.hashCode ^
        quantity.hashCode ^
        price.hashCode ^
        description.hashCode ^
        coverUrl.hashCode ^
        rating.hashCode;
  }
}
