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

  test('chooses the highest-scoring feasible three-item set within budget', () {
    final results = recommender.recommend(
      menu,
      const OmakasePreferences(budgetInPaisa: 100000),
    );

    expect(results.map((food) => food.id), [
      'crunchy-prawn-roll',
      'salmon-nigiri',
      'miso-soup',
    ]);
    expect(results, hasLength(3));
    expect(
      results.fold<int>(0, (total, food) => total + food.priceInPaisa),
      lessThanOrEqualTo(100000),
    );
  });

  test('adventurous and spicy preferences change ranking and selection', () {
    final classic = recommender.recommend(
      menu,
      const OmakasePreferences(budgetInPaisa: 100000),
    );
    final adventurous = recommender.recommend(
      menu,
      const OmakasePreferences(
        adventurous: true,
        budgetInPaisa: 100000,
      ),
    );
    final mild = recommender.recommend(
      menu,
      const OmakasePreferences(adventurous: true, budgetInPaisa: 150000),
    );
    final spicy = recommender.recommend(
      menu,
      const OmakasePreferences(
        adventurous: true,
        preferSpicy: true,
        budgetInPaisa: 150000,
      ),
    );

    expect(
      classic.map((food) => food.id),
      isNot(adventurous.map((food) => food.id)),
    );
    expect(adventurous.first.id, 'salmon-egg-gunkan');
    expect(mild.first.id, 'salmon-egg-gunkan');
    expect(spicy.first.id, 'spicy-tuna-roll');
    expect(
      mild.map((food) => food.id).toSet(),
      spicy.map((food) => food.id).toSet(),
    );
  });

  test('skips an expensive top-ranked dish for a better budget-fitting set', () {
    final results = recommender.recommend(
      menu,
      const OmakasePreferences(budgetInPaisa: 70000),
    );

    expect(results.map((food) => food.id), [
      'salmon-nigiri',
      'avocado-cucumber-roll',
      'miso-soup',
    ]);
    expect(results.fold<int>(0, (sum, food) => sum + food.priceInPaisa), 62000);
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
