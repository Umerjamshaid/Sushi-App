import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:uiapp/main.dart';
import 'package:uiapp/models/Shop_models.dart';

void main() {
  testWidgets('intro opens the menu and search filters results',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (context) => ShopModels(),
        child: const MyApp(),
      ),
    );

    expect(find.text('A little joy,\nrolled fresh.'), findsOneWidget);
    await tester.tap(find.text('Explore the menu'));
    await tester.pumpAndSettle();

    expect(find.text('What sounds good?'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'not on the menu');
    await tester.pump();

    expect(find.text('No dishes found'), findsOneWidget);
  });
}
