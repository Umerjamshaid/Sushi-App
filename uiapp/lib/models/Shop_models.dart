import 'package:flutter/foundation.dart';
import 'package:uiapp/models/food_model.dart';
import 'package:uiapp/models/order_model.dart';

class ShopModels extends ChangeNotifier {
  final List<FoodModel> _foodMenu = [
    FoodModel(
      name: "Salmon",
      price: "120.00",
      imagePath: "lib/images/gunkan.png",
      rating: "4.8",
      category: "Sushi",
    ),
    FoodModel(
      name: "Tuna",
      price: "480.00",
      imagePath: "lib/images/maki.png",
      rating: "4.7",
      category: "Sushi",
    ),
    FoodModel(
      name: "Salmon Egg Gunkan",
      price: "360.00",
      imagePath: "lib/images/salmon_egg.png",
      rating: "4.9",
      category: "Sushi",
    ),
    FoodModel(
      name: "Tuna Maki",
      price: "420.00",
      imagePath: "lib/images/tuna.png",
      rating: "4.6",
      category: "Sushi",
    ),
    FoodModel(
      name: "Seafood Rice Bowl",
      price: "620.00",
      imagePath: "lib/images/rice.png",
      rating: "4.8",
      category: "Rice",
    ),
    FoodModel(
      name: "Gunkan Platter",
      price: "780.00",
      imagePath: "lib/images/gunkan.png",
      rating: "4.9",
      category: "Seafood",
    ),
  ];

  final List<FoodModel> _cart = [];
  final Map<FoodModel, int> _quantities = {};
  final List<FoodModel> _favorites = [];
  OrderModel? _latestOrder;

  List<FoodModel> get foodMenu => List.unmodifiable(_foodMenu);
  List<FoodModel> get cart => List.unmodifiable(_cart);
  List<FoodModel> get favorites => List.unmodifiable(_favorites);
  OrderModel? get latestOrder => _latestOrder;
  int get cartItemCount => _quantities.values.fold(0, (sum, quantity) => sum + quantity);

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
    notifyListeners();
  }

  void clearCart() {
    _cart.clear();
    _quantities.clear();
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

  bool isFavorite(FoodModel food) {
    return _favorites.contains(food);
  }

  int getSubtotalInCents() {
    return _cart.fold(
      0,
      (total, food) => total + food.priceInCents * quantityFor(food),
    );
  }

  OrderModel? placeDemoOrder() {
    if (_cart.isEmpty) return null;

    final now = DateTime.now();
    _latestOrder = OrderModel(
      id: 'SM${now.millisecondsSinceEpoch}',
      placedAt: now,
      items: List.unmodifiable(
        _cart.map(
          (food) => OrderLineItem(
            name: food.name,
            imagePath: food.imagePath,
            quantity: quantityFor(food),
            unitPriceInCents: food.priceInCents,
          ),
        ),
      ),
      totalInCents: getSubtotalInCents(),
    );
    _cart.clear();
    _quantities.clear();
    notifyListeners();
    return _latestOrder;
  }

  double getTotalPrice() {
    return getSubtotalInCents() / 100;
  }
}
