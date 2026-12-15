import 'package:uiapp/models/money.dart';

class FoodModel {
  FoodModel({
    required this.id,
    required this.name,
    required this.priceInPaisa,
    required this.imagePath,
    required this.rating,
    required this.category,
    required this.description,
    required List<String> dietaryTags,
    required List<String> allergens,
    required this.isCooked,
    required this.isAdventurous,
    this.spiceLevel = 0,
  }) : dietaryTags = List.unmodifiable(dietaryTags),
       allergens = List.unmodifiable(allergens);

  final String id;
  final String name;
  final int priceInPaisa;
  final String? imagePath;
  final double rating;
  final String category;
  final String description;
  final List<String> dietaryTags;
  final List<String> allergens;
  final bool isCooked;
  final bool isAdventurous;
  final int spiceLevel;

  String get formattedPrice => formatPaisa(priceInPaisa);
}
