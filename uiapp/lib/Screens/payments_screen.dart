import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:uiapp/Themes/Colors.dart';
import 'package:uiapp/models/Shop_models.dart';
import 'package:uiapp/models/app_settings.dart';
import 'package:uiapp/models/checkout_validation.dart';
import 'package:uiapp/models/money.dart';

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
        final hasItems = shop.cart.isNotEmpty;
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
                        _orderSummary(shop),
                        const SizedBox(height: 22),
                        Text(
                          'Delivery details',
                          style: GoogleFonts.dmSans(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _nameController,
                          textCapitalization: TextCapitalization.words,
                          textInputAction: TextInputAction.next,
                          decoration: const InputDecoration(
                            labelText: 'Recipient name',
                            prefixIcon: Icon(Icons.person_outline),
                            border: OutlineInputBorder(),
                          ),
                          validator: CheckoutValidation.recipientName,
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _phoneController,
                          keyboardType: TextInputType.phone,
                          textInputAction: TextInputAction.next,
                          decoration: const InputDecoration(
                            labelText: 'Contact number',
                            prefixIcon: Icon(Icons.phone_outlined),
                            border: OutlineInputBorder(),
                          ),
                          validator: CheckoutValidation.phoneNumber,
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _addressController,
                          textCapitalization: TextCapitalization.sentences,
                          minLines: 2,
                          maxLines: 3,
                          decoration: const InputDecoration(
                            labelText: 'Delivery address',
                            hintText: 'Street, area, building or landmark',
                            alignLabelWithHint: true,
                            prefixIcon: Icon(Icons.location_on_outlined),
                            border: OutlineInputBorder(),
                          ),
                          validator: CheckoutValidation.deliveryAddress,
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
                            onPressed: () => _placeDemoOrder(shop),
                            style: FilledButton.styleFrom(
                              backgroundColor: primaryColor,
                              foregroundColor: Colors.white,
                            ),
                            child: Text(
                              'Place demo order · ${_formatPaisa(shop.getTotalInPaisa())}',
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

  Widget _orderSummary(ShopModels shop) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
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
                    style: GoogleFonts.dmSans(fontWeight: FontWeight.w600),
                  ),
                ),
                Text(
                  _formatPaisa(food.priceInPaisa * shop.quantityFor(food)),
                  style: GoogleFonts.dmSans(fontWeight: FontWeight.w600),
                ),
              ],
            ),
            const SizedBox(height: 12),
          ],
          const Divider(height: 18),
          _summaryLine('Subtotal', shop.getSubtotalInPaisa()),
          const SizedBox(height: 8),
          _summaryLine('Delivery', shop.getDeliveryFeeInPaisa()),
          if (shop.getDiscountInPaisa() > 0) ...[
            const SizedBox(height: 8),
            _summaryLine('ROLL10 demo discount', -shop.getDiscountInPaisa()),
          ],
          const Divider(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total · ${shop.cartItemCount} items',
                style: GoogleFonts.dmSans(fontWeight: FontWeight.w700),
              ),
              Text(
                _formatPaisa(shop.getTotalInPaisa()),
                style: GoogleFonts.dmSans(
                  color: primaryColor,
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _summaryLine(String label, int amountInPaisa) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: GoogleFonts.dmSans(fontSize: 12)),
        Text(
          amountInPaisa < 0
              ? '-${_formatPaisa(-amountInPaisa)}'
              : _formatPaisa(amountInPaisa),
          style: GoogleFonts.dmSans(fontSize: 12),
        ),
      ],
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
    );
    final order = shop.placeDemoOrder(
      recipientName: _nameController.text,
      phoneNumber: _phoneController.text,
      deliveryAddress: _addressController.text,
    );
    if (order == null) return;

    Navigator.pushReplacementNamed(context, '/order_confirmation_screen');
  }

  String _formatPaisa(int paisa) => formatPaisa(paisa);
}
