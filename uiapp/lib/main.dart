import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart' as shadcn;
import 'package:uiapp/Screens/cart_screen.dart';
import 'package:uiapp/Screens/delivery_details_screen.dart';
import 'package:uiapp/Screens/favorites_screen.dart';
import 'package:uiapp/Screens/intro_screen.dart';
import 'package:uiapp/Screens/menu_screen.dart';
import 'package:uiapp/Screens/omakase_screen.dart';
import 'package:uiapp/Screens/order_confirmation_screen.dart';
import 'package:uiapp/Screens/order_tracking_screen.dart';
import 'package:uiapp/Screens/payments_screen.dart';
import 'package:uiapp/Screens/profile_screen.dart';
import 'package:uiapp/Themes/Colors.dart';
import 'package:uiapp/models/Shop_models.dart';
import 'package:uiapp/models/app_settings.dart';

void main() {
  GoogleFonts.config.allowRuntimeFetching = false;
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => ShopModels()),
        ChangeNotifierProvider(create: (context) => AppSettings()),
      ],
      child: Consumer<AppSettings>(
        builder: (context, settings, child) => MyApp(
          themeMode:
              settings.isDarkMode ? ThemeMode.dark : ThemeMode.light,
        ),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, this.themeMode = ThemeMode.system});

  final ThemeMode themeMode;

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(statusBarColor: Colors.transparent),
    );
    return MaterialApp(
      title: 'Sushi Orbit',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryColor,
          secondary: secondaryColor,
        ),
        scaffoldBackgroundColor: backgroundColor,
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryColor,
          secondary: secondaryColor,
          brightness: Brightness.dark,
        ),
      ),
      themeMode: themeMode,
      builder: (context, child) => shadcn.ShadcnUI(
        child: child ?? const SizedBox.shrink(),
      ),
      home: const IntroScreen(),
      routes: {
        '/intro_screen': (context) => const IntroScreen(),
        '/menu_screen': (context) => const MenuScreen(),
        '/cart_screen': (context) => const CartScreen(),
        '/payment_screen': (context) => const PaymentScreen(),
        '/favorites_screen': (context) => const FavoritesScreen(),
        '/profile_screen': (context) => const ProfileScreen(),
        '/order_tracking_screen': (context) => const OrderTrackingScreen(),
        '/omakase_screen': (context) => const OmakaseScreen(),
        '/order_confirmation_screen': (context) =>
            const OrderConfirmationScreen(),
        '/delivery_details_screen': (context) => const DeliveryDetailsScreen(),
      },
    );
  }
}
