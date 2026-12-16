import 'package:uiapp/models/food_model.dart';

enum MenuSort {
  popular,
  priceAscending,
  topRated,
}

class MenuFilters {
  const MenuFilters({
    this.minimumRating = 0,
    this.maximumPriceInPaisa,
    this.dietaryTag,
    this.sort = MenuSort.popular,
  });

  final double minimumRating;
  final int? maximumPriceInPaisa;
  final String? dietaryTag;
  final MenuSort sort;

  bool get isDefault =>
      minimumRating == 0 &&
      maximumPriceInPaisa == null &&
      dietaryTag == null &&
      sort == MenuSort.popular;

  MenuFilters copyWith({
    double? minimumRating,
    int? maximumPriceInPaisa,
    bool clearMaximumPrice = false,
    String? dietaryTag,
    bool clearDietaryTag = false,
    MenuSort? sort,
  }) {
    return MenuFilters(
      minimumRating: minimumRating ?? this.minimumRating,
      maximumPriceInPaisa: clearMaximumPrice
          ? null
          : maximumPriceInPaisa ?? this.maximumPriceInPaisa,
      dietaryTag:
          clearDietaryTag ? null : dietaryTag ?? this.dietaryTag,
      sort: sort ?? this.sort,
    );
  }
}

List<FoodModel> filterMenu({
  required List<FoodModel> menu,
  required String query,
  required String category,
  required MenuFilters filters,
}) {
  final normalizedQuery = query.trim().toLowerCase();
  final queryTokens = _searchTokens(normalizedQuery);
  final maximumPrice = filters.maximumPriceInPaisa;
  final matches = menu.where((food) {
    final matchesCategory = category == 'All' || food.category == category;
    final searchableText =
        '${food.name} ${food.category} ${food.dietaryTags.join(' ')}'
            .toLowerCase();
    final searchableTokens = _searchTokens(searchableText).toSet();
    final matchesQuery = normalizedQuery.isEmpty ||
        searchableText.contains(normalizedQuery) ||
        (queryTokens.isNotEmpty &&
            queryTokens.every(searchableTokens.contains));
    final matchesRating = food.rating >= filters.minimumRating;
    final matchesPrice =
        maximumPrice == null || food.priceInPaisa <= maximumPrice;
    final matchesDiet = filters.dietaryTag == null ||
        food.dietaryTags.contains(filters.dietaryTag);
    return matchesCategory &&
        matchesQuery &&
        matchesRating &&
        matchesPrice &&
        matchesDiet;
  }).toList();

  switch (filters.sort) {
    case MenuSort.popular:
      break;
    case MenuSort.priceAscending:
      matches.sort((first, second) =>
          first.priceInPaisa.compareTo(second.priceInPaisa));
      break;
    case MenuSort.topRated:
      matches.sort((first, second) => second.rating.compareTo(first.rating));
      break;
  }
  return List.unmodifiable(matches);
}

List<String> _searchTokens(String value) => value
    .split(RegExp(r'[^a-z0-9]+'))
    .where((token) => token.isNotEmpty)
    .map(_singularize)
    .toList();

String _singularize(String token) {
  if (token.endsWith('ies') && token.length > 3) {
    return '${token.substring(0, token.length - 3)}y';
  }
  if (token.endsWith('s') &&
      !token.endsWith('ss') &&
      token.length > 3) {
    return token.substring(0, token.length - 1);
  }
  return token;
}
