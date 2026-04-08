class ProductModel {
  final String id;
  final String name;
  final String description;
  final double price;
  final double rating;
  final int    deliveryTime;
  final String imageUrl;
  final String category;
  final bool   isFavorite;

  const ProductModel({
    required this.id, required this.name, required this.description,
    required this.price, required this.rating, required this.deliveryTime,
    required this.imageUrl, required this.category, this.isFavorite = false,
  });

  ProductModel copyWith({bool? isFavorite}) => ProductModel(
    id: id, name: name, description: description, price: price,
    rating: rating, deliveryTime: deliveryTime, imageUrl: imageUrl,
    category: category, isFavorite: isFavorite ?? this.isFavorite,
  );

  String get formattedPrice  => '\$${price.toStringAsFixed(2)}';
  String get formattedRating => rating.toStringAsFixed(1);
}