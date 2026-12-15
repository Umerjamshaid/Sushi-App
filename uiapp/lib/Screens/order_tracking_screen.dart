import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:uiapp/Themes/Colors.dart';
import 'package:uiapp/models/Shop_models.dart';
import 'package:uiapp/models/order_model.dart';

class OrderTrackingScreen extends StatelessWidget {
  const OrderTrackingScreen({super.key});

  static const _statuses = [
    'Order placed',
    'Confirmed by the kitchen',
    'Being prepared',
    'On the way',
    'Delivered',
  ];

  static const _descriptions = [
    'Your demo order has been received.',
    'Next, the kitchen would confirm it.',
    'Your dishes would be prepared fresh.',
    'A delivery partner would bring your order.',
    'This final step is a demo placeholder.',
  ];

  @override
  Widget build(BuildContext context) {
    return Consumer<ShopModels>(
      builder: (context, shop, child) {
        final order = shop.latestOrder;
        return Scaffold(
          backgroundColor: const Color(0xFFF8F7F3),
          appBar: AppBar(
            backgroundColor: const Color(0xFFF8F7F3),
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
                color: const Color(0xFF20231F),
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
                            _statuses[order.status.index],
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
                              'Total · Rs. ${(order.totalInCents / 100).toStringAsFixed(2)}',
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
                        color: const Color(0xFF20231F),
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'This preview shows the order stages; live delivery updates are not connected.',
                      style: GoogleFonts.dmSans(
                        color: Colors.grey[700],
                        fontSize: 12,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 18),
                    for (var index = 0; index < _statuses.length; index++)
                      _timelineStep(
                        title: _statuses[index],
                        subtitle: _descriptions[index],
                        isActive: index <= order.status.index,
                        isConnectorActive:
                            index < order.status.index,
                        isLast: index == _statuses.length - 1,
                      ),
                    const SizedBox(height: 14),
                    OutlinedButton.icon(
                      onPressed: () => Navigator.pushNamedAndRemoveUntil(
                        context,
                        '/menu_screen',
                        (route) => route.settings.name == '/menu_screen',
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
                color: Colors.grey[600],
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
    required String title,
    required String subtitle,
    required bool isActive,
    required bool isConnectorActive,
    required bool isLast,
  }) {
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
                    color: isActive ? primaryColor : const Color(0xFFD8D8D2),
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
                          : const Color(0xFFE0E0DB),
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
                          ? const Color(0xFF20231F)
                          : Colors.grey[500],
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subtitle,
                    style: GoogleFonts.dmSans(
                      fontSize: 11,
                      color: Colors.grey[600],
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
}
