import 'package:flutter/foundation.dart';
import 'package:uiapp/models/food_model.dart';
import 'package:uiapp/models/order_model.dart';

class ShopModels extends ChangeNotifier {
  static const int passportStampsPerReward = 8;
  static const int standardDeliveryFeeInPaisa = 12000;
  static const int freeDeliveryThresholdInPaisa = 150000;
  static const String demoPromoCode = 'ROLL10';

  final List<FoodModel> _foodMenu = [
    FoodModel(
      id: 'salmon-nigiri',
      name: 'Salmon Nigiri',
      priceInPaisa: 12000,
      imagePath: 'lib/images/gunkan.png',
      rating: 4.8,
      category: 'Sushi',
      description:
          'Silky salmon over gently seasoned rice, finished with a bright brush of citrus.',
      dietaryTags: ['Pescatarian'],
      allergens: ['Fish'],
      isCooked: false,
      isAdventurous: false,
    ),
    FoodModel(
      id: 'tuna-maki',
      name: 'Tuna Maki',
      priceInPaisa: 48000,
      imagePath: 'lib/images/maki.png',
      rating: 4.7,
      category: 'Sushi',
      description:
          'A classic maki roll with tuna, crisp cucumber, and a touch of toasted sesame.',
      dietaryTags: ['Pescatarian'],
      allergens: ['Fish', 'Sesame'],
      isCooked: false,
      isAdventurous: false,
    ),
    FoodModel(
      id: 'salmon-egg-gunkan',
      name: 'Salmon Egg Gunkan',
      priceInPaisa: 36000,
      imagePath: 'lib/images/salmon_egg.png',
      rating: 4.9,
      category: 'Sushi',
      description:
          'A delicate seaweed cup with salmon and jewel-like roe for a little pop of brine.',
      dietaryTags: ['Pescatarian'],
      allergens: ['Fish', 'Egg'],
      isCooked: false,
      isAdventurous: true,
    ),
    FoodModel(
      id: 'crunchy-prawn-roll',
      name: 'Crunchy Prawn Roll',
      priceInPaisa: 64000,
      imagePath: 'lib/images/gunkan.png',
      rating: 4.8,
      category: 'Seafood',
      description:
          'Golden prawn, cool cucumber, and a crisp crumb with a mild house sauce.',
      dietaryTags: ['Pescatarian', 'Cooked'],
      allergens: ['Crustaceans', 'Gluten', 'Egg'],
      isCooked: true,
      isAdventurous: false,
    ),
    FoodModel(
      id: 'avocado-cucumber-roll',
      name: 'Avocado Cucumber Roll',
      priceInPaisa: 32000,
      imagePath: 'lib/images/maki.png',
      rating: 4.6,
      category: 'Sushi',
      description:
          'Creamy avocado and cool cucumber rolled with seasoned rice and nori.',
      dietaryTags: ['Vegetarian', 'Vegan'],
      allergens: [],
      isCooked: false,
      isAdventurous: false,
    ),
    FoodModel(
      id: 'seafood-rice-bowl',
      name: 'Seafood Rice Bowl',
      priceInPaisa: 62000,
      imagePath: 'lib/images/rice.png',
      rating: 4.8,
      category: 'Rice',
      description:
          'Warm rice with a lively mix of seafood, greens, and a savory soy dressing.',
      dietaryTags: ['Pescatarian', 'Cooked'],
      allergens: ['Fish', 'Soy', 'Sesame'],
      isCooked: true,
      isAdventurous: true,
      spiceLevel: 1,
    ),
    FoodModel(
      id: 'spicy-tuna-roll',
      name: 'Spicy Tuna Roll',
      priceInPaisa: 52000,
      imagePath: 'lib/images/tuna.png',
      rating: 4.7,
      category: 'Sushi',
      description:
          'Tuna with a lively chili dressing, balanced by cool cucumber and rice.',
      dietaryTags: ['Pescatarian', 'Spicy'],
      allergens: ['Fish', 'Sesame'],
      isCooked: false,
      isAdventurous: true,
      spiceLevel: 2,
    ),
    FoodModel(
      id: 'miso-soup',
      name: 'Miso Soup',
      priceInPaisa: 18000,
      imagePath: 'lib/images/rice.png',
      rating: 4.5,
      category: 'Sides',
      description:
          'A comforting bowl of miso broth with wakame and soft tofu.',
      dietaryTags: ['Vegetarian', 'Vegan', 'Cooked'],
      allergens: ['Soy'],
      isCooked: true,
      isAdventurous: false,
    ),
  ];

  final List<FoodModel> _cart = [];
  final Map<FoodModel, int> _quantities = {};
  final List<FoodModel> _favorites = [];
  OrderModel? _latestOrder;
  String? _appliedPromoCode;
  int _demoOrdersPlaced = 0;

  List<FoodModel> get foodMenu => List.unmodifiable(_foodMenu);
  List<FoodModel> get cart => List.unmodifiable(_cart);
  List<FoodModel> get favorites => List.unmodifiable(_favorites);
  OrderModel? get latestOrder => _latestOrder;
  String? get appliedPromoCode => _appliedPromoCode;
  int get cartItemCount =>
      _quantities.values.fold(0, (sum, quantity) => sum + quantity);
  int get passportStamps => _demoOrdersPlaced % passportStampsPerReward;
  int get passportRewardsEarned =>
      _demoOrdersPlaced ~/ passportStampsPerReward;

  int quantityFor(FoodModel food) => _quantities[food] ?? 0;

  void addToCart(FoodModel food, [int quantity = 1]) {
    if (quantity <= 0) return;
    if (!_quantities.containsKey(food)) {
      _cart.add(food);
    }
    _quantities[food] = quantityFor(food) + quantity;
    notifyListeners();
  }

  void incrementCartItem(FoodModel food) => addToCart(food);

  void decrementCartItem(FoodModel food) {
    final quantity = quantityFor(food);
    if (quantity <= 1) {
      removeFromCart(food);
      return;
    }
    _quantities[food] = quantity - 1;
    notifyListeners();
  }

  void removeFromCart(FoodModel food) {
    _cart.remove(food);
    _quantities.remove(food);
    if (_cart.isEmpty) _appliedPromoCode = null;
    notifyListeners();
  }

  void clearCart() {
    _cart.clear();
    _quantities.clear();
    _appliedPromoCode = null;
    notifyListeners();
  }

  void toggleFavorite(FoodModel food) {
    if (_favorites.contains(food)) {
      _favorites.remove(food);
    } else {
      _favorites.add(food);
    }
    notifyListeners();
  }

  bool isFavorite(FoodModel food) => _favorites.contains(food);

  int getSubtotalInPaisa() {
    return _cart.fold(
      0,
      (total, food) => total + food.priceInPaisa * quantityFor(food),
    );
  }

  int getDeliveryFeeInPaisa() {
    final subtotal = getSubtotalInPaisa();
    if (subtotal == 0 || subtotal >= freeDeliveryThresholdInPaisa) return 0;
    return standardDeliveryFeeInPaisa;
  }

  int getDiscountInPaisa() {
    if (_appliedPromoCode != demoPromoCode) return 0;
    return getSubtotalInPaisa() ~/ 10;
  }

  int getTotalInPaisa() {
    return getSubtotalInPaisa() +
        getDeliveryFeeInPaisa() -
        getDiscountInPaisa();
  }

  bool applyPromoCode(String code) {
    if (code.trim().toUpperCase() != demoPromoCode || _cart.isEmpty) {
      return false;
    }
    _appliedPromoCode = demoPromoCode;
    notifyListeners();
    return true;
  }

  void removePromoCode() {
    if (_appliedPromoCode == null) return;
    _appliedPromoCode = null;
    notifyListeners();
  }

  OrderModel? placeDemoOrder({
    required String recipientName,
    required String phoneNumber,
    required String deliveryAddress,
    String deliveryCity = 'Karachi',
  }) {
    if (_cart.isEmpty) return null;

    final now = DateTime.now();
    final subtotal = getSubtotalInPaisa();
    _latestOrder = OrderModel(
      id: 'SO-${now.millisecondsSinceEpoch}-${_demoOrdersPlaced + 1}',
      placedAt: now,
      items: List.unmodifiable(
        _cart.map(
          (food) => OrderLineItem(
            foodId: food.id,
            name: food.name,
            imagePath: food.imagePath,
            quantity: quantityFor(food),
            unitPriceInPaisa: food.priceInPaisa,
          ),
        ),
      ),
      recipientName: recipientName.trim(),
      phoneNumber: phoneNumber.trim(),
      deliveryAddress: deliveryAddress.trim(),
      deliveryCity: deliveryCity.trim(),
      subtotalInPaisa: subtotal,
      deliveryFeeInPaisa: getDeliveryFeeInPaisa(),
      discountInPaisa: getDiscountInPaisa(),
      totalInPaisa: getTotalInPaisa(),
    );
    _demoOrdersPlaced++;
    _cart.clear();
    _quantities.clear();
    _appliedPromoCode = null;
    notifyListeners();
    return _latestOrder;
  }

  void advanceDemoOrderStatus() {
    final order = _latestOrder;
    if (order == null || order.status == OrderStatus.delivered) return;
    _latestOrder = order.copyWith(
      status: OrderStatus.values[order.status.index + 1],
    );
    notifyListeners();
  }
}
