class Product6 {
  final int id;
  final String title;
  final String descreption;
  final double price;
  final String thumbnail;
  final String category;
  final double rating;
  final int stock;

  Product6(
    this.id,
    this.title,
    this.descreption,
    this.price,
    this.thumbnail,
    this.category,
    this.rating,
    this.stock,
  );

  factory Product6.fromJson(Map<String, dynamic> json) {
    return Product6(
      json['id'] as int,
      json['title'] as String,
      json['description'] as String,
      (json['price'] as num).toDouble(),
      json['thumbnail'] as String,
      json['category'] as String,
      (json['rating'] as num).toDouble(),
      json['stock'] as int,
    );
  }
}
