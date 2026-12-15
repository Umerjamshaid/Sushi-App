import 'package:uiapp/models/food_model.dart';

class OmakasePreferences {
  const OmakasePreferences({
    this.cookedOnly = false,
    this.vegetarianOnly = false,
    this.preferSpicy = false,
    this.adventurous = false,
    this.budgetInPaisa = 100000,
  });

  final bool cookedOnly;
  final bool vegetarianOnly;
  final bool preferSpicy;
  final bool adventurous;
  final int budgetInPaisa;
}

class OmakaseRecommender {
  const OmakaseRecommender();

  List<FoodModel> recommend(
    List<FoodModel> menu,
    OmakasePreferences preferences,
  ) {
    final candidates = menu.where((food) {
      final meetsCookingPreference =
          !preferences.cookedOnly || food.isCooked;
      final meetsDietaryPreference =
          !preferences.vegetarianOnly ||
          food.dietaryTags.contains('Vegetarian');
      return meetsCookingPreference &&
          meetsDietaryPreference &&
          food.priceInPaisa <= preferences.budgetInPaisa;
    }).toList()
      ..sort((first, second) {
        final scoreDifference =
            _score(second, preferences).compareTo(_score(first, preferences));
        if (scoreDifference != 0) return scoreDifference;
        return first.id.compareTo(second.id);
      });

    final recommendations = <FoodModel>[];
    var remainingBudget = preferences.budgetInPaisa;
    for (final food in candidates) {
      if (food.priceInPaisa > remainingBudget) continue;
      recommendations.add(food);
      remainingBudget -= food.priceInPaisa;
      if (recommendations.length == 3) break;
    }
    return List.unmodifiable(recommendations);
  }

  int _score(FoodModel food, OmakasePreferences preferences) {
    var score = (food.rating * 100).round();
    if (food.isAdventurous == preferences.adventurous) score += 100;
    if (preferences.preferSpicy) {
      score += food.spiceLevel * 20;
    } else {
      score -= food.spiceLevel * 10;
    }
    return score;
  }
}
