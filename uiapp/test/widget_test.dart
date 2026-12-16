import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:uiapp/Screens/intro_screen.dart';
import 'package:uiapp/main.dart';
import 'package:uiapp/models/Shop_models.dart';
import 'package:uiapp/models/app_settings.dart';

void main() {
  GoogleFonts.config.allowRuntimeFetching = false;

  testWidgets('intro opens the menu and search filters results',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (context) => ShopModels()),
          ChangeNotifierProvider(create: (context) => AppSettings()),
        ],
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

  testWidgets('intro layout stays scrollable on a short viewport',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(800, 360);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: IntroScreen()));

    expect(find.text('A little joy,\nrolled fresh.'), findsOneWidget);
    expect(find.byType(SingleChildScrollView), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
