import 'package:flutter_test/flutter_test.dart';
import 'package:uiapp/models/Shop_models.dart';
import 'package:uiapp/models/omakase_recommender.dart';

void main() {
  final menu = ShopModels().foodMenu;
  const recommender = OmakaseRecommender();

  test('recommendations honor cooking and vegetarian preferences', () {
    final results = recommender.recommend(
      menu,
      const OmakasePreferences(
        cookedOnly: true,
        vegetarianOnly: true,
        budgetInPaisa: 100000,
      ),
    );

    expect(results, hasLength(1));
    expect(results.single.name, 'Miso Soup');
    expect(results.every((food) => food.isCooked), isTrue);
    expect(
      results.every((food) => food.dietaryTags.contains('Vegetarian')),
      isTrue,
    );
  });

  test('recommendations stay within total budget and return at most three', () {
    final results = recommender.recommend(
      menu,
      const OmakasePreferences(budgetInPaisa: 100000),
    );

    expect(results.length, lessThanOrEqualTo(3));
    expect(
      results.fold<int>(0, (total, food) => total + food.priceInPaisa),
      lessThanOrEqualTo(100000),
    );
  });

  test('returns no suggestions when the budget is below every menu price', () {
    expect(
      recommender.recommend(
        menu,
        const OmakasePreferences(budgetInPaisa: 100),
      ),
      isEmpty,
    );
  });
}
