import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:uiapp/Components/delivery_details_fields.dart';
import 'package:uiapp/Components/money_summary_row.dart';
import 'package:uiapp/Themes/Colors.dart';
import 'package:uiapp/models/Shop_models.dart';
import 'package:uiapp/models/app_settings.dart';
import 'package:uiapp/models/money.dart';
import 'package:uiapp/models/order_model.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _phoneController;
  late final TextEditingController _addressController;
  OrderModel? _placedOrder;

  @override
  void initState() {
    super.initState();
    final settings = context.read<AppSettings>();
    _nameController = TextEditingController(text: settings.recipientName);
    _phoneController = TextEditingController(text: settings.phoneNumber);
    _addressController = TextEditingController(text: settings.deliveryAddress);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ShopModels>(
      builder: (context, shop, child) {
        final colors = Theme.of(context).colorScheme;
        final settings = context.watch<AppSettings>();
        final hasItems = shop.cart.isNotEmpty || _placedOrder != null;
        return Scaffold(
          backgroundColor: colors.surface,
          appBar: AppBar(
            title: Text(
              'CHECKOUT',
              style: GoogleFonts.dmSans(
                fontSize: 13,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.4,
              ),
            ),
            centerTitle: true,
          ),
          body: SafeArea(
            child: hasItems
                ? Form(
                    key: _formKey,
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(22, 8, 22, 24),
                      children: [
                        Text(
                          'One last look.',
                          style: GoogleFonts.dmSerifDisplay(fontSize: 30),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          'Confirm where your freshly made order should go.',
                          style: GoogleFonts.dmSans(
                            color: colors.onSurfaceVariant,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 19),
                        _orderSummary(shop, _placedOrder),
                        const SizedBox(height: 22),
                        Text(
                          'Delivery details',
                          style: GoogleFonts.dmSans(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: colors.surfaceContainerLow,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.location_on_outlined,
                                color: colors.primary,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Delivery city',
                                      style: GoogleFonts.dmSans(
                                        color: colors.onSurfaceVariant,
                                        fontSize: 11,
                                      ),
                                    ),
                                    Text(
                                      settings.deliveryCity,
                                      style: GoogleFonts.dmSans(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        DeliveryDetailsFields(
                          nameController: _nameController,
                          phoneController: _phoneController,
                          addressController: _addressController,
                        ),
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            color: colors.secondaryContainer,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Text(
                            'Demo checkout only. No card details are collected and no real payment or delivery service is connected. Your order and address stay in local app memory for this session.',
                            style: GoogleFonts.dmSans(
                              color: colors.onSecondaryContainer,
                              fontSize: 11,
                              height: 1.5,
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),
                        SizedBox(
                          height: 52,
                          child: FilledButton(
                            onPressed: _placedOrder == null
                                ? () => _placeDemoOrder(shop)
                                : null,
                            style: FilledButton.styleFrom(
                              backgroundColor: primaryColor,
                              foregroundColor: Colors.white,
                            ),
                            child: Text(
                              'Place demo order · '
                              '${_formatPaisa(_placedOrder?.totalInPaisa ?? shop.getTotalInPaisa())}',
                              style: GoogleFonts.dmSans(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                : _emptyCheckout(context),
          ),
        );
      },
    );
  }

  Widget _orderSummary(ShopModels shop, OrderModel? placedOrder) {
    final colors = Theme.of(context).colorScheme;
    final itemCount = placedOrder?.itemCount ?? shop.cartItemCount;
    final subtotalInPaisa =
        placedOrder?.subtotalInPaisa ?? shop.getSubtotalInPaisa();
    final deliveryFeeInPaisa =
        placedOrder?.deliveryFeeInPaisa ?? shop.getDeliveryFeeInPaisa();
    final discountInPaisa =
        placedOrder?.discountInPaisa ?? shop.getDiscountInPaisa();
    final totalInPaisa = placedOrder?.totalInPaisa ?? shop.getTotalInPaisa();
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          if (placedOrder != null)
            for (final item in placedOrder.items) ...[
              MoneySummaryRow(
                label: '${item.quantity} × ${item.name}',
                amountInPaisa: item.totalInPaisa,
              ),
              const SizedBox(height: 12),
            ]
          else
            for (final food in shop.cart) ...[
              MoneySummaryRow(
                label: '${shop.quantityFor(food)} × ${food.name}',
                amountInPaisa: food.priceInPaisa * shop.quantityFor(food),
              ),
              const SizedBox(height: 12),
            ],
          const Divider(height: 18),
          MoneySummaryRow(
            label: 'Subtotal',
            amountInPaisa: subtotalInPaisa,
          ),
          const SizedBox(height: 8),
          MoneySummaryRow(
            label: 'Delivery',
            amountInPaisa: deliveryFeeInPaisa,
          ),
          if (discountInPaisa > 0) ...[
            const SizedBox(height: 8),
            MoneySummaryRow(
              label: '${ShopModels.demoPromoCode} demo discount',
              amountInPaisa: -discountInPaisa,
              amountColor: Colors.green[700],
            ),
          ],
          const Divider(height: 20),
          MoneySummaryRow(
            label: 'Total · $itemCount ${itemCount == 1 ? 'item' : 'items'}',
            amountInPaisa: totalInPaisa,
            emphasized: true,
            labelColor: colors.onSurface,
            amountColor: primaryColor,
          ),
        ],
      ),
    );
  }

  Widget _emptyCheckout(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.shopping_bag_outlined, size: 42, color: primaryColor),
          const SizedBox(height: 14),
          Text(
            'Nothing to check out yet',
            style: GoogleFonts.dmSans(fontWeight: FontWeight.w700),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Back to cart'),
          ),
        ],
      ),
    );
  }

  void _placeDemoOrder(ShopModels shop) {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final settings = context.read<AppSettings>();
    settings.saveDeliveryDetails(
      recipientName: _nameController.text,
      phoneNumber: _phoneController.text,
      deliveryAddress: _addressController.text,
      deliveryCity: settings.deliveryCity,
    );
    final order = shop.placeDemoOrder(
      recipientName: _nameController.text,
      phoneNumber: _phoneController.text,
      deliveryAddress: _addressController.text,
      deliveryCity: settings.deliveryCity,
    );
    if (order == null) return;

    setState(() => _placedOrder = order);
    Navigator.pushReplacementNamed(context, '/order_confirmation_screen');
  }

  String _formatPaisa(int paisa) => formatPaisa(paisa);
}
