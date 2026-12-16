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

    var bestSet = <FoodModel>[];
    int? bestScore;

    void search(int start, int remainingBudget, List<FoodModel> selected) {
      if (selected.isNotEmpty) {
        final score = selected.fold<int>(
          0,
          (total, food) => total + _score(food, preferences),
        );
        final currentBestScore = bestScore;
        if (currentBestScore == null ||
            score > currentBestScore ||
            (score == currentBestScore && selected.length > bestSet.length)) {
          bestScore = score;
          bestSet = List.of(selected);
        }
      }

      if (selected.length == 3) return;
      for (var index = start; index < candidates.length; index++) {
        final food = candidates[index];
        if (food.priceInPaisa > remainingBudget) continue;
        selected.add(food);
        search(
          index + 1,
          remainingBudget - food.priceInPaisa,
          selected,
        );
        selected.removeLast();
      }
    }

    search(0, preferences.budgetInPaisa, []);
    return List.unmodifiable(bestSet);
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
