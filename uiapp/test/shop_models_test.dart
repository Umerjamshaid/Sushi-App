import 'package:flutter_test/flutter_test.dart';
import 'package:uiapp/models/Shop_models.dart';

void main() {
  group('ShopModels cart', () {
    test('merges repeated additions and calculates quantity totals', () {
      final shop = ShopModels();
      final food = shop.foodMenu.first;

      shop.addToCart(food, 2);
      shop.addToCart(food);

      expect(shop.cart, [food]);
      expect(shop.quantityFor(food), 3);
      expect(shop.cartItemCount, 3);
      expect(shop.getSubtotalInCents(), food.priceInCents * 3);
    });

    test('decrementing the last item removes it from the cart', () {
      final shop = ShopModels();
      final food = shop.foodMenu.first;
      shop.addToCart(food);

      shop.decrementCartItem(food);

      expect(shop.cart, isEmpty);
      expect(shop.quantityFor(food), 0);
      expect(shop.cartItemCount, 0);
    });

    test('clearCart removes item quantities as well as products', () {
      final shop = ShopModels();
      final food = shop.foodMenu.first;
      shop.addToCart(food, 2);

      shop.clearCart();

      expect(shop.cart, isEmpty);
      expect(shop.cartItemCount, 0);
      expect(shop.getSubtotalInCents(), 0);
    });

    test('placeDemoOrder snapshots the cart and empties it', () {
      final shop = ShopModels();
      final food = shop.foodMenu.first;
      shop.addToCart(food, 2);

      final order = shop.placeDemoOrder();

      expect(order, isNotNull);
      final placedOrder = order!;
      expect(placedOrder.items.single.name, food.name);
      expect(placedOrder.items.single.quantity, 2);
      expect(placedOrder.totalInCents, food.priceInCents * 2);
      expect(shop.latestOrder, same(placedOrder));
      expect(shop.cart, isEmpty);
      expect(shop.cartItemCount, 0);
    });

    test('cannot place an order from an empty cart', () {
      final shop = ShopModels();

      expect(shop.placeDemoOrder(), isNull);
      expect(shop.latestOrder, isNull);
    });
  });
}
