import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:uiapp/Screens/order_confirmation_screen.dart';
import 'package:uiapp/models/Shop_models.dart';

void main() {
  testWidgets('shows the local order confirmation and saved order summary',
      (WidgetTester tester) async {
    final shop = ShopModels();
    shop.addToCart(shop.foodMenu.first, 2);
    shop.placeDemoOrder(
      recipientName: 'Amina',
      phoneNumber: '03001234567',
      deliveryAddress: '12 Main Street, Karachi',
    );

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: shop,
        child: const MaterialApp(home: OrderConfirmationScreen()),
      ),
    );

    expect(find.text('Your order is in the orbit.'), findsOneWidget);
    expect(find.textContaining('Order #SO-'), findsOneWidget);
    expect(find.textContaining('2 × Salmon Nigiri'), findsOneWidget);
    expect(find.text('Rs. 360.00'), findsOneWidget);
    expect(find.text('DEMO CONFIRMATION · NO PAYMENT TAKEN'), findsOneWidget);
  });
}
