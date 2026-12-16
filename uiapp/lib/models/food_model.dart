class FoodModel {
  final String name;
  final String price;
  final String? imagePath;
  final String rating;
  final String category;

  FoodModel({
    required this.name,
    required this.price,
    required this.imagePath,
    required this.rating,
    required this.category,
  });

  int get priceInCents => ((double.tryParse(price) ?? 0) * 100).round();
}
