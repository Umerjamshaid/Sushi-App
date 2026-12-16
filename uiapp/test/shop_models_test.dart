import 'package:flutter_test/flutter_test.dart';
import 'package:uiapp/models/Shop_models.dart';
import 'package:uiapp/models/order_model.dart';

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
      expect(shop.getSubtotalInPaisa(), food.priceInPaisa * 3);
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

    test('decrementing a multi-quantity item keeps it in the cart', () {
      final shop = ShopModels();
      final food = shop.foodMenu.first;
      shop.addToCart(food, 2);

      shop.decrementCartItem(food);

      expect(shop.quantityFor(food), 1);
      expect(shop.cartItemCount, 1);
      expect(shop.cart, [food]);
    });

    test('clearCart removes item quantities and promo code', () {
      final shop = ShopModels();
      final food = shop.foodMenu.first;
      shop.addToCart(food, 2);
      shop.applyPromoCode(ShopModels.demoPromoCode);

      shop.clearCart();

      expect(shop.cart, isEmpty);
      expect(shop.cartItemCount, 0);
      expect(shop.getSubtotalInPaisa(), 0);
      expect(shop.appliedPromoCode, isNull);
    });

    test('calculates delivery, promo discount, and total in integer paisa', () {
      final shop = ShopModels();
      final food = shop.foodMenu.first;
      shop.addToCart(food, 2);

      expect(shop.getDeliveryFeeInPaisa(), ShopModels.standardDeliveryFeeInPaisa);
      expect(shop.applyPromoCode(ShopModels.demoPromoCode), isTrue);
      expect(shop.getDiscountInPaisa(), food.priceInPaisa * 2 ~/ 10);
      expect(
        shop.getTotalInPaisa(),
        food.priceInPaisa * 2 +
            ShopModels.standardDeliveryFeeInPaisa -
            food.priceInPaisa * 2 ~/ 10,
      );
      expect(shop.applyPromoCode('NOPE'), isFalse);
    });

    test('free delivery starts at exact threshold and is charged just below', () {
      final shop = ShopModels();
      final seafood = shop.foodMenu.singleWhere(
        (food) => food.id == 'seafood-rice-bowl',
      );
      final salmonEgg = shop.foodMenu.singleWhere(
        (food) => food.id == 'salmon-egg-gunkan',
      );
      final spicyTuna = shop.foodMenu.singleWhere(
        (food) => food.id == 'spicy-tuna-roll',
      );
      shop.addToCart(seafood);
      shop.addToCart(salmonEgg);

      expect(shop.getSubtotalInPaisa(), 98000);
      expect(
        shop.getDeliveryFeeInPaisa(),
        ShopModels.standardDeliveryFeeInPaisa,
      );
      shop.addToCart(spicyTuna);

      expect(shop.getSubtotalInPaisa(), ShopModels.freeDeliveryThresholdInPaisa);
      expect(shop.getDeliveryFeeInPaisa(), 0);
    });

    test('removing the final item clears the applied promo code', () {
      final shop = ShopModels();
      final food = shop.foodMenu.first;
      shop.addToCart(food);
      expect(shop.applyPromoCode(ShopModels.demoPromoCode), isTrue);

      shop.decrementCartItem(food);

      expect(shop.appliedPromoCode, isNull);
      shop.addToCart(food);
      expect(shop.getDiscountInPaisa(), 0);
    });
  });

  group('ShopModels demo orders', () {
    test('snapshots the cart, clears it, and advances local order status', () {
      final shop = ShopModels();
      final food = shop.foodMenu.first;
      shop.addToCart(food, 2);

      final order = shop.placeDemoOrder(
        recipientName: 'Sushi Orbit Guest',
        phoneNumber: '03001234567',
        deliveryAddress: '12 Demo Street, Karachi',
      );

      expect(order, isNotNull);
      final placedOrder = order!;
      expect(placedOrder.id, startsWith('SO-'));
      expect(placedOrder.items.single.name, food.name);
      expect(placedOrder.items.single.quantity, 2);
      expect(placedOrder.totalInPaisa, food.priceInPaisa * 2 + 12000);
      expect(placedOrder.status, OrderStatus.placed);
      expect(shop.latestOrder, same(placedOrder));
      expect(shop.cart, isEmpty);
      expect(shop.cartItemCount, 0);

      for (var index = 0; index < 4; index++) {
        shop.advanceDemoOrderStatus();
      }
      expect(shop.latestOrder!.status, OrderStatus.delivered);
      shop.advanceDemoOrderStatus();
      expect(shop.latestOrder!.status, OrderStatus.delivered);
    });

    test('cannot place an order from an empty cart', () {
      final shop = ShopModels();

      expect(
        shop.placeDemoOrder(
          recipientName: 'Sushi Orbit Guest',
          phoneNumber: '03001234567',
          deliveryAddress: '12 Demo Street, Karachi',
        ),
        isNull,
      );
      expect(shop.latestOrder, isNull);
    });
  });
}
