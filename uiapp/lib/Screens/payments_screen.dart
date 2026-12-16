import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:uiapp/Themes/Colors.dart';
import 'package:uiapp/models/Shop_models.dart';

class PaymentScreen extends StatelessWidget {
  const PaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ShopModels>(
      builder: (context, shop, child) {
        final hasItems = shop.cart.isNotEmpty;
        return Scaffold(
          backgroundColor: const Color(0xFFF8F7F3),
          appBar: AppBar(
            backgroundColor: const Color(0xFFF8F7F3),
            elevation: 0,
            leading: IconButton(
              tooltip: 'Back to cart',
              icon: const Icon(Icons.arrow_back_rounded),
              onPressed: () => Navigator.pop(context),
            ),
            title: Text(
              'CHECKOUT',
              style: GoogleFonts.dmSans(
                fontSize: 13,
                fontWeight: FontWeight.w800,
                color: const Color(0xFF20231F),
                letterSpacing: 1.4,
              ),
            ),
            centerTitle: true,
          ),
          body: SafeArea(
            child: hasItems
                ? ListView(
                    padding: const EdgeInsets.fromLTRB(22, 12, 22, 24),
                    children: [
                      Text(
                        'One last look.',
                        style: GoogleFonts.dmSerifDisplay(
                          fontSize: 30,
                          color: const Color(0xFF20231F),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Your order is prepared fresh after you place it.',
                        style: GoogleFonts.dmSans(
                          color: Colors.grey[700],
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 22),
                      Container(
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          children: [
                            for (final food in shop.cart) ...[
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      '${shop.quantityFor(food)} × ${food.name}',
                                      style: GoogleFonts.dmSans(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    'Rs. ${((food.priceInCents * shop.quantityFor(food)) / 100).toStringAsFixed(2)}',
                                    style: GoogleFonts.dmSans(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 14),
                            ],
                            const Divider(height: 20),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Subtotal · ${shop.cartItemCount} items',
                                  style: GoogleFonts.dmSans(
                                    color: Colors.grey[700],
                                  ),
                                ),
                                Text(
                                  'Rs. ${shop.getTotalPrice().toStringAsFixed(2)}',
                                  style: GoogleFonts.dmSans(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.all(17),
                        decoration: BoxDecoration(
                          color: const Color(0xFFECEFE7),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.info_outline_rounded,
                              color: Color(0xFF4F654C),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                'Demo checkout only. This prototype does not collect card details or process a real payment.',
                                style: GoogleFonts.dmSans(
                                  color: const Color(0xFF3F5140),
                                  fontSize: 12,
                                  height: 1.45,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      SizedBox(
                        height: 52,
                        child: FilledButton(
                          onPressed: () => _placeDemoOrder(context, shop),
                          style: FilledButton.styleFrom(
                            backgroundColor: primaryColor,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: Text(
                            'Place demo order',
                            style: GoogleFonts.dmSans(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ],
                  )
                : Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.shopping_bag_outlined,
                          color: primaryColor,
                          size: 42,
                        ),
                        const SizedBox(height: 14),
                        Text(
                          'Nothing to check out yet',
                          style: GoogleFonts.dmSans(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Back to cart'),
                        ),
                      ],
                    ),
                  ),
          ),
        );
      },
    );
  }

  void _placeDemoOrder(BuildContext context, ShopModels shop) {
    final order = shop.placeDemoOrder();
    if (order == null) return;

    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: const Icon(Icons.check_circle_outline, color: primaryColor),
        title: const Text('Demo order placed'),
        content: const Text(
          'Your test order is ready for the kitchen. No payment was taken.',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/order_tracking_screen',
                (route) => route.settings.name == '/menu_screen',
              );
            },
            child: const Text('Track demo order'),
          ),
        ],
      ),
    );
  }
}
