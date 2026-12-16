import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:uiapp/Components/money_summary_row.dart';
import 'package:uiapp/Themes/Colors.dart';
import 'package:uiapp/models/Shop_models.dart';
import 'package:uiapp/models/food_model.dart';
import 'package:uiapp/models/money.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final TextEditingController _promoController = TextEditingController();

  @override
  void dispose() {
    _promoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Consumer<ShopModels>(
      builder: (context, shop, child) => Scaffold(
        backgroundColor: colors.surface,
        appBar: AppBar(
          backgroundColor: colors.surface,
          elevation: 0,
          leading: IconButton(
            tooltip: 'Back to menu',
            icon: const Icon(Icons.arrow_back_rounded),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            'YOUR CART',
            style: GoogleFonts.dmSans(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.4,
            ),
          ),
          centerTitle: true,
        ),
        body: shop.cart.isEmpty
            ? _emptyCart(context)
            : SafeArea(
                top: false,
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(18, 8, 18, 20),
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(4, 0, 4, 18),
                      child: Text(
                        '${shop.cartItemCount} ${shop.cartItemCount == 1 ? 'item' : 'items'} · Freshly made for you',
                        style: GoogleFonts.dmSans(
                          color: colors.onSurfaceVariant,
                          fontSize: 13,
                        ),
                      ),
                    ),
                    for (var index = 0; index < shop.cart.length; index++) ...[
                      if (index > 0) const SizedBox(height: 12),
                      _CartItem(
                        food: shop.cart[index],
                        quantity: shop.quantityFor(shop.cart[index]),
                        onIncrement: () =>
                            shop.incrementCartItem(shop.cart[index]),
                        onDecrement: () =>
                            shop.decrementCartItem(shop.cart[index]),
                        onRemove: () => shop.removeFromCart(shop.cart[index]),
                      ),
                    ],
                    const SizedBox(height: 14),
                    _cartSummary(shop),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _cartSummary(ShopModels shop) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.fromLTRB(22, 16, 22, 20),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (shop.appliedPromoCode == null)
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _promoController,
                      onSubmitted: (_) => _applyPromoCode(shop),
                      textCapitalization: TextCapitalization.characters,
                      decoration: const InputDecoration(
                        labelText: 'Demo promo code',
                        hintText: 'Try ${ShopModels.demoPromoCode}',
                        isDense: true,
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filledTonal(
                    tooltip: 'Apply demo code',
                    onPressed: () => _applyPromoCode(shop),
                    icon: const Icon(Icons.arrow_forward),
                  ),
                ],
              )
            else
              Align(
                alignment: Alignment.centerLeft,
                child: InputChip(
                  label: Text('${ShopModels.demoPromoCode} · 10% demo discount'),
                  onDeleted: () {
                    shop.removePromoCode();
                    _promoController.clear();
                  },
                ),
              ),
            const SizedBox(height: 14),
            MoneySummaryRow(
              label: 'Subtotal',
              amountInPaisa: shop.getSubtotalInPaisa(),
            ),
            const SizedBox(height: 6),
            MoneySummaryRow(
              label: shop.getDeliveryFeeInPaisa() == 0
                  ? 'Delivery · free'
                  : 'Delivery',
              amountInPaisa: shop.getDeliveryFeeInPaisa(),
            ),
            if (shop.getDiscountInPaisa() > 0) ...[
              const SizedBox(height: 6),
              MoneySummaryRow(
                label: 'Demo discount',
                amountInPaisa: -shop.getDiscountInPaisa(),
                amountColor: Colors.green[700],
              ),
            ],
            const Divider(height: 22),
            MoneySummaryRow(
              label: 'Total',
              amountInPaisa: shop.getTotalInPaisa(),
              emphasized: true,
            ),
            const SizedBox(height: 5),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Free delivery from ${formatPaisa(ShopModels.freeDeliveryThresholdInPaisa)} · no tax is calculated in this demo.',
                style: GoogleFonts.dmSans(
                  fontSize: 10,
                  color: colors.onSurfaceVariant,
                ),
              ),
            ),
            const SizedBox(height: 15),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: FilledButton(
                onPressed: () => Navigator.pushNamed(context, '/payment_screen'),
                style: FilledButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: Text(
                  'Continue to checkout',
                  style: GoogleFonts.dmSans(fontWeight: FontWeight.w700),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _applyPromoCode(ShopModels shop) {
    final applied = shop.applyPromoCode(_promoController.text);
    FocusScope.of(context).unfocus();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          applied
              ? '${ShopModels.demoPromoCode} demo discount applied.'
              : 'That demo code is not valid. Try ${ShopModels.demoPromoCode}.',
        ),
      ),
    );
  }

  Widget _emptyCart(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 86,
              width: 86,
              decoration: BoxDecoration(
                color: primaryColor.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(28),
              ),
              child: const Icon(
                Icons.shopping_bag_outlined,
                color: primaryColor,
                size: 38,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Your cart is taking a breather',
              textAlign: TextAlign.center,
              style: GoogleFonts.dmSerifDisplay(fontSize: 25),
            ),
            const SizedBox(height: 8),
            Text(
              'Find something delicious and we’ll get it rolling.',
              textAlign: TextAlign.center,
              style: GoogleFonts.dmSans(
                color: colors.onSurfaceVariant,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 22),
            FilledButton(
              onPressed: () => Navigator.pop(context),
              style: FilledButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: Colors.white,
              ),
              child: const Text('Explore the menu'),
            ),
          ],
        ),
      ),
    );
  }

}

class _CartItem extends StatelessWidget {
  const _CartItem({
    required this.food,
    required this.quantity,
    required this.onIncrement,
    required this.onDecrement,
    required this.onRemove,
  });

  final FoodModel food;
  final int quantity;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(20),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final compact = constraints.maxWidth < 360;
          final thumbnail = ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Container(
              height: compact ? 68.0 : 82.0,
              width: compact ? 68.0 : 82.0,
              color: colors.surfaceContainerHighest,
              child: Image.asset(
                food.imagePath ?? '',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Icon(
                  Icons.ramen_dining,
                  color: colors.onSurfaceVariant,
                ),
              ),
            ),
          );
          final details = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                food.category.toUpperCase(),
                style: GoogleFonts.dmSans(
                  color: colors.onSurfaceVariant,
                  fontSize: 9,
                  letterSpacing: 1,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                food.name,
                maxLines: compact ? 2 : 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.dmSans(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 5),
              Text(
                food.formattedPrice,
                style: GoogleFonts.dmSans(
                  color: primaryColor,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          );
          final quantityControls = Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _QuantityButton(
                icon: Icons.remove,
                label: 'Decrease quantity',
                onPressed: onDecrement,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: compact ? 6 : 11),
                child: Text(
                  '$quantity',
                  style: GoogleFonts.dmSans(
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                  ),
                ),
              ),
              _QuantityButton(
                icon: Icons.add,
                label: 'Increase quantity',
                onPressed: onIncrement,
              ),
            ],
          );
          final removeButton = IconButton(
            tooltip: 'Remove ${food.name}',
            onPressed: onRemove,
            icon: Icon(
              Icons.close_rounded,
              color: colors.onSurfaceVariant,
              size: 19,
            ),
          );

          if (compact) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    thumbnail,
                    const SizedBox(width: 12),
                    Expanded(child: details),
                    removeButton,
                  ],
                ),
                const SizedBox(height: 4),
                Align(
                  alignment: Alignment.centerRight,
                  child: quantityControls,
                ),
              ],
            );
          }

          return Row(
            children: [
              thumbnail,
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    details,
                    const SizedBox(height: 8),
                    quantityControls,
                  ],
                ),
              ),
              removeButton,
            ],
          );
        },
      ),
    );
  }
}

class _QuantityButton extends StatelessWidget {
  const _QuantityButton({
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 44,
      height: 44,
      child: IconButton.filledTonal(
        tooltip: label,
        onPressed: onPressed,
        padding: EdgeInsets.zero,
        iconSize: 15,
        icon: Icon(icon),
      ),
    );
  }
}
