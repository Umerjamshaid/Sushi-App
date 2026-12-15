import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:uiapp/Themes/Colors.dart';
import 'package:uiapp/models/Shop_models.dart';
import 'package:uiapp/models/money.dart';
import 'package:uiapp/models/order_model.dart';

class OrderTrackingScreen extends StatelessWidget {
  const OrderTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ShopModels>(
      builder: (context, shop, child) {
        final order = shop.latestOrder;
        final colors = Theme.of(context).colorScheme;
        return Scaffold(
          backgroundColor: colors.surface,
          appBar: AppBar(
            backgroundColor: colors.surface,
            elevation: 0,
            leading: IconButton(
              tooltip: 'Back',
              icon: const Icon(Icons.arrow_back_rounded),
              onPressed: () => Navigator.pop(context),
            ),
            title: Text(
              'ORDER STATUS',
              style: GoogleFonts.dmSans(
                fontSize: 13,
                fontWeight: FontWeight.w800,
                color: colors.onSurface,
                letterSpacing: 1.4,
              ),
            ),
            centerTitle: true,
          ),
          body: order == null
              ? _emptyState(context)
              : ListView(
                  padding: const EdgeInsets.fromLTRB(22, 12, 22, 30),
                  children: [
                    Container(
                      padding: const EdgeInsets.all(21),
                      decoration: BoxDecoration(
                        color: const Color(0xFF242C25),
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 42,
                                height: 42,
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: const Icon(
                                  Icons.delivery_dining_rounded,
                                  color: Color(0xFFF7A58D),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  'DEMO ORDER · NOT LIVE TRACKING',
                                  style: GoogleFonts.dmSans(
                                    color: Colors.white70,
                                    fontSize: 9,
                                    letterSpacing: 1.1,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 22),
                          Text(
                            order.status.label,
                            style: GoogleFonts.dmSerifDisplay(
                              color: Colors.white,
                              fontSize: 27,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Order #${_shortId(order.id)} · ${order.itemCount} ${order.itemCount == 1 ? 'item' : 'items'}',
                            style: GoogleFonts.dmSans(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '${order.recipientName} · ${order.phoneNumber}\n${order.deliveryAddress}',
                            style: GoogleFonts.dmSans(
                              color: Colors.white70,
                              fontSize: 11,
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 18),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 9,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              'Total · ${formatPaisa(order.totalInPaisa)}',
                              style: GoogleFonts.dmSans(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 26),
                    Text(
                      'The journey',
                      style: GoogleFonts.dmSans(
                        color: colors.onSurface,
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'This preview shows the order stages; live delivery updates are not connected.',
                      style: GoogleFonts.dmSans(
                        color: colors.onSurfaceVariant,
                        fontSize: 12,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 18),
                    for (var index = 0;
                        index < OrderStatus.values.length;
                        index++)
                      _timelineStep(
                        context: context,
                        title: OrderStatus.values[index].label,
                        subtitle: _statusDescription(index, order.status.index),
                        isActive: index <= order.status.index,
                        isConnectorActive:
                            index < order.status.index,
                        isLast: index == OrderStatus.values.length - 1,
                      ),
                    const SizedBox(height: 14),
                    if (order.status != OrderStatus.delivered)
                      FilledButton.icon(
                        onPressed: shop.advanceDemoOrderStatus,
                        icon: const Icon(Icons.fast_forward_rounded),
                        label: const Text('Simulate next demo update'),
                      )
                    else
                      Text(
                        'Demo journey complete.',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.dmSans(
                          color: colors.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    const SizedBox(height: 9),
                    OutlinedButton.icon(
                      onPressed: () => Navigator.pushNamedAndRemoveUntil(
                        context,
                        '/menu_screen',
                        (route) => route.isFirst,
                      ),
                      icon: const Icon(Icons.restaurant_menu),
                      label: const Text('Back to menu'),
                    ),
                  ],
                ),
        );
      },
    );
  }

  Widget _emptyState(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.delivery_dining,
              size: 46,
              color: primaryColor,
            ),
            const SizedBox(height: 14),
            Text(
              'No order to track yet',
              style: GoogleFonts.dmSans(
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 7),
            Text(
              'Once you place a demo order, its progress will show up here.',
              textAlign: TextAlign.center,
              style: GoogleFonts.dmSans(
                color: colors.onSurfaceVariant,
                height: 1.45,
              ),
            ),
            const SizedBox(height: 16),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Back'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _timelineStep({
    required BuildContext context,
    required String title,
    required String subtitle,
    required bool isActive,
    required bool isConnectorActive,
    required bool isLast,
  }) {
    final colors = Theme.of(context).colorScheme;
    return SizedBox(
      height: 78,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 24,
            child: Column(
              children: [
                Container(
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(
                    color: isActive ? primaryColor : colors.outlineVariant,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      color: isConnectorActive
                          ? primaryColor.withValues(alpha: 0.45)
                          : colors.outlineVariant,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 0, bottom: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.dmSans(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: isActive
                          ? Theme.of(context).colorScheme.onSurface
                          : Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subtitle,
                    style: GoogleFonts.dmSans(
                      fontSize: 11,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _shortId(String id) =>
      id.length > 6 ? id.substring(id.length - 6) : id;

  String _statusDescription(int index, int currentIndex) {
    if (index < currentIndex) return 'Completed in this local demo preview.';
    if (index > currentIndex) return 'Not simulated yet.';
    if (index == OrderStatus.placed.index) {
      return 'This order is saved in local app memory.';
    }
    if (index == OrderStatus.delivered.index) {
      return 'The demo order journey is complete.';
    }
    return 'Current simulated demo step.';
  }
}
