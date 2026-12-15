import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:uiapp/models/Shop_models.dart';
import 'package:uiapp/models/money.dart';

class OrderConfirmationScreen extends StatelessWidget {
  const OrderConfirmationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Consumer<ShopModels>(
      builder: (context, shop, child) {
        final order = shop.latestOrder;
        return Scaffold(
          backgroundColor: colors.surface,
          appBar: AppBar(title: const Text('Order confirmation')),
          body: order == null
              ? _emptyState(context)
              : SafeArea(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(22, 12, 22, 28),
                    children: [
                      Container(
                        padding: const EdgeInsets.all(22),
                        decoration: BoxDecoration(
                          color: const Color(0xFF242C25),
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Column(
                          children: [
                            const Icon(
                              Icons.check_circle_outline_rounded,
                              color: Color(0xFFE9CB8A),
                              size: 48,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'Your order is in the orbit.',
                              textAlign: TextAlign.center,
                              style: GoogleFonts.dmSerifDisplay(
                                color: Colors.white,
                                fontSize: 27,
                              ),
                            ),
                            const SizedBox(height: 7),
                            Text(
                              'DEMO CONFIRMATION · NO PAYMENT TAKEN',
                              textAlign: TextAlign.center,
                              style: GoogleFonts.dmSans(
                                color: Colors.white70,
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1,
                              ),
                            ),
                            const SizedBox(height: 14),
                            SelectableText(
                              'Order #${order.id}',
                              textAlign: TextAlign.center,
                              style: GoogleFonts.dmSans(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 21),
                      Text(
                        'Order summary',
                        style: GoogleFonts.dmSans(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.all(17),
                        decoration: BoxDecoration(
                          color: colors.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(19),
                        ),
                        child: Column(
                          children: [
                            for (final item in order.items) ...[
                              _summaryLine(
                                context,
                                '${item.quantity} × ${item.name}',
                                item.totalInPaisa,
                              ),
                              const SizedBox(height: 9),
                            ],
                            const Divider(height: 17),
                            _summaryLine(
                              context,
                              'Subtotal',
                              order.subtotalInPaisa,
                            ),
                            const SizedBox(height: 8),
                            _summaryLine(
                              context,
                              'Delivery',
                              order.deliveryFeeInPaisa,
                            ),
                            if (order.discountInPaisa > 0) ...[
                              const SizedBox(height: 8),
                              _summaryLine(
                                context,
                                'ROLL10 demo discount',
                                -order.discountInPaisa,
                              ),
                            ],
                            const Divider(height: 18),
                            _summaryLine(
                              context,
                              'Total',
                              order.totalInPaisa,
                              isTotal: true,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 17),
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: const Icon(Icons.location_on_outlined),
                        title: Text(
                          '${order.recipientName} · ${order.phoneNumber}',
                          style: GoogleFonts.dmSans(
                            fontWeight: FontWeight.w700,
                            fontSize: 13,
                          ),
                        ),
                        subtitle: Text(order.deliveryAddress),
                      ),
                      const SizedBox(height: 12),
                      FilledButton.icon(
                        onPressed: () => Navigator.pushNamed(
                          context,
                          '/order_tracking_screen',
                        ),
                        icon: const Icon(Icons.route_outlined),
                        label: const Text('View demo order status'),
                      ),
                      const SizedBox(height: 8),
                      TextButton(
                        onPressed: () => Navigator.pushNamedAndRemoveUntil(
                          context,
                          '/menu_screen',
                          (route) => route.isFirst,
                        ),
                        child: const Text('Back to menu'),
                      ),
                      Text(
                        'This order exists only in local app memory. No real payment or delivery service is connected.',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.dmSans(
                          color: colors.onSurfaceVariant,
                          fontSize: 11,
                          height: 1.45,
                        ),
                      ),
                    ],
                  ),
                ),
        );
      },
    );
  }

  Widget _summaryLine(
    BuildContext context,
    String label,
    int amountInPaisa, {
    bool isTotal = false,
  }) {
    final colors = Theme.of(context).colorScheme;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            label,
            style: GoogleFonts.dmSans(
              color: isTotal ? colors.onSurface : colors.onSurfaceVariant,
              fontSize: isTotal ? 14 : 12,
              fontWeight: isTotal ? FontWeight.w800 : FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Text(
          formatPaisa(amountInPaisa),
          style: GoogleFonts.dmSans(
            color: isTotal ? colors.primary : colors.onSurface,
            fontSize: isTotal ? 15 : 12,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  Widget _emptyState(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.receipt_long_outlined, size: 44),
            const SizedBox(height: 12),
            Text(
              'No demo order to confirm',
              style: GoogleFonts.dmSans(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 5),
            Text(
              'Place an order from your cart to see its confirmation here.',
              textAlign: TextAlign.center,
              style: TextStyle(color: colors.onSurfaceVariant),
            ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Go back'),
            ),
          ],
        ),
      ),
    );
  }
}
