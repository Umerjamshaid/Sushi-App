import 'package:flutter_test/flutter_test.dart';
import 'package:uiapp/models/Shop_models.dart';
import 'package:uiapp/models/menu_filter.dart';

void main() {
  final menu = ShopModels().foodMenu;

  test('search matches names and dietary tags without case sensitivity', () {
    final results = filterMenu(
      menu: menu,
      query: '  VEGAN ',
      category: 'All',
      filters: const MenuFilters(),
    );

    expect(results, isNotEmpty);
    expect(results.every((food) => food.dietaryTags.contains('Vegan')), isTrue);

    final nameResults = filterMenu(
      menu: menu,
      query: 'nigiri',
      category: 'All',
      filters: const MenuFilters(),
    );
    expect(nameResults.map((food) => food.id), ['salmon-nigiri']);
  });

  test('search treats a plural rolls query as matching roll dishes', () {
    final results = filterMenu(
      menu: menu,
      query: 'rolls',
      category: 'All',
      filters: const MenuFilters(),
    );

    expect(
      results.map((food) => food.id),
      containsAll([
        'crunchy-prawn-roll',
        'avocado-cucumber-roll',
        'spicy-tuna-roll',
      ]),
    );
  });

  test('category, rating, price, and dietary filters combine', () {
    final results = filterMenu(
      menu: menu,
      query: '',
      category: 'Sushi',
      filters: const MenuFilters(
        minimumRating: 4.7,
        maximumPriceInPaisa: 50000,
        dietaryTag: 'Pescatarian',
      ),
    );

    expect(results, hasLength(3));
    expect(
      results.every(
        (food) =>
            food.category == 'Sushi' &&
            food.rating >= 4.7 &&
            food.priceInPaisa <= 50000 &&
            food.dietaryTags.contains('Pescatarian'),
      ),
      isTrue,
    );
  });

  test('sorts matching menu items by price or rating', () {
    final cheapestFirst = filterMenu(
      menu: menu,
      query: '',
      category: 'All',
      filters: const MenuFilters(sort: MenuSort.priceAscending),
    );
    final topRated = filterMenu(
      menu: menu,
      query: '',
      category: 'All',
      filters: const MenuFilters(sort: MenuSort.topRated),
    );

    expect(
      cheapestFirst.first.priceInPaisa,
      menu.map((food) => food.priceInPaisa).reduce((a, b) => a < b ? a : b),
    );
    expect(topRated.first.rating, 4.9);
  });

  test('returns an empty result for a query with no matching dishes', () {
    expect(
      filterMenu(
        menu: menu,
        query: 'not on the menu',
        category: 'All',
        filters: const MenuFilters(),
      ),
      isEmpty,
    );
  });
}
