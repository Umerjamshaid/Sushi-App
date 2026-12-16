import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:uiapp/Screens/cart_screen.dart';
import 'package:uiapp/models/Shop_models.dart';

void main() {
  GoogleFonts.config.allowRuntimeFetching = false;

  testWidgets('submitting the promo field applies the code', (
    WidgetTester tester,
  ) async {
    final shop = ShopModels();
    shop.addToCart(shop.foodMenu.first);

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: shop,
        child: const MaterialApp(home: CartScreen()),
      ),
    );

    final promoField = find.byType(TextField);
    await tester.ensureVisible(promoField);
    await tester.enterText(promoField, ShopModels.demoPromoCode);
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();

    expect(shop.appliedPromoCode, ShopModels.demoPromoCode);
    expect(find.textContaining('10% demo discount'), findsOneWidget);
  });

  testWidgets('cart item controls fit a 320 px wide screen', (
    WidgetTester tester,
  ) async {
    final originalPhysicalSize = tester.view.physicalSize;
    final originalDevicePixelRatio = tester.view.devicePixelRatio;
    addTearDown(() {
      tester.view.physicalSize = originalPhysicalSize;
      tester.view.devicePixelRatio = originalDevicePixelRatio;
    });

    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 800);

    final shop = ShopModels();
    shop.addToCart(shop.foodMenu.first);

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: shop,
        child: const MaterialApp(home: CartScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byTooltip('Decrease quantity'), findsOneWidget);
    expect(find.byTooltip('Increase quantity'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
