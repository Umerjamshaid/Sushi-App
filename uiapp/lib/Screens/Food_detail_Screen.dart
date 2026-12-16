import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:uiapp/Components/button.dart';
import 'package:uiapp/Themes/Colors.dart';
import 'package:uiapp/models/Shop_models.dart';
import 'package:uiapp/models/food_model.dart';
import 'package:uiapp/models/money.dart';

class FoodDetailScreen extends StatefulWidget {
  final FoodModel food;
  const FoodDetailScreen({super.key, required this.food});

  @override
  State<FoodDetailScreen> createState() => _FoodDetailScreenState();
}

class _FoodDetailScreenState extends State<FoodDetailScreen> {
  //decrement_Quantity_funtions
  int quantityCount = 1;

  //decrement quantity
  void decrementQuantity() {
    setState(() {
      if (quantityCount > 0) {
        quantityCount--;
      }
    });
  }

  //indecrement quantity
  void incrementQuantity() {
    setState(() {
      quantityCount++;
    });
  }

  // ADD to cart Method
  void add_To_Cart() {
    if (quantityCount > 0) {
      final shop = context.read<ShopModels>();
      shop.addToCart(widget.food, quantityCount);

      showDialog(
        barrierDismissible: false,
        context: context,
        builder: (context) => AlertDialog(
          backgroundColor: Theme.of(context).colorScheme.surfaceContainerLow,
          content: Text(
            'Added to your cart',
            style: TextStyle(fontWeight: FontWeight.normal, fontSize: 20),
            textAlign: TextAlign.center,
          ),
          actions: [
            // okay button
            IconButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              icon: const Icon(Icons.done),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Watch shop to rebuild when favorite status changes
    final shop = context.watch<ShopModels>();
    final isFavorite = shop.isFavorite(widget.food);
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () => shop.toggleFavorite(widget.food),
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? primaryColor : colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Listveiw of the Food Details ETC
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0),
                child: ListView(
                  children: [
                    // image
                    Image.asset(
                      widget.food.imagePath ?? '',
                      height: 200,
                      errorBuilder: (context, error, stackTrace) => Container(
                        height: 200,
                        alignment: Alignment.center,
                        color: colors.surfaceContainerLow,
                        child: Icon(
                          Icons.ramen_dining,
                          size: 64,
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ),
                    const SizedBox(height: 25),

                    // rating
                    Row(
                      children: [
                        const Icon(Icons.star_rounded, color: accentGold),
                        const SizedBox(width: 5),
                        Text(
                          widget.food.rating.toStringAsFixed(1),
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.onSurfaceVariant,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          widget.food.category,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 25),

                    // food name
                    Text(
                      widget.food.name,
                      style: GoogleFonts.dmSerifDisplay(fontSize: 28),
                    ),
                    const SizedBox(height: 25),
                    // foood Discriptions
                    Text(
                      'About this dish',
                      style: TextStyle(
                        color: colors.onSurface,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    const SizedBox(height: 10),

                    Text(
                      widget.food.description,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                        fontSize: 14,
                        height: 1.65,
                      ),
                    ),
                    const SizedBox(height: 18),
                    if (widget.food.dietaryTags.isNotEmpty)
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        children: widget.food.dietaryTags
                            .map((tag) => Chip(label: Text(tag)))
                            .toList(),
                      ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Theme.of(context)
                            .colorScheme
                            .surfaceContainerLow,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Text(
                        'Allergens: ${widget.food.allergens.isEmpty ? 'No listed allergens in this demo entry' : widget.food.allergens.join(', ')}. These notes are not verified; confirm with the restaurant before ordering.',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                          fontSize: 12,
                          height: 1.45,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // 💳 Bottom Price & Quantity Section
            Container(
              decoration: BoxDecoration(
                color: colors.surfaceContainerLow,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 20,
                    offset: Offset(0, -5),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(25),
                child: Column(
                  children: [
                    _priceAndQuantity(colors),

                    SizedBox(height: 20),

                    // Add to Cart Button
                    MyButton(
                      text: quantityCount > 0
                          ? 'Add $quantityCount to Cart'
                          : 'Choose quantity',
                      onTap: quantityCount > 0 ? add_To_Cart : null,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _priceAndQuantity(ColorScheme colors) {
    final price = widget.food.priceInPaisa *
        (quantityCount > 0 ? quantityCount : 1);
    final quantitySelector = Container(
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: colors.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton.filled(
            tooltip: 'Decrease quantity',
            onPressed: quantityCount > 0 ? decrementQuantity : null,
            style: IconButton.styleFrom(
              constraints: const BoxConstraints.tightFor(
                width: 48,
                height: 48,
              ),
              padding: EdgeInsets.zero,
              backgroundColor: primaryColor,
              foregroundColor: Colors.white,
            ),
            icon: const Icon(Icons.remove),
          ),
          SizedBox(
            width: 42,
            child: Text(
              quantityCount.toString(),
              textAlign: TextAlign.center,
              style: TextStyle(
                color: colors.onSurface,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ),
          IconButton.filled(
            tooltip: 'Increase quantity',
            onPressed: incrementQuantity,
            style: IconButton.styleFrom(
              constraints: const BoxConstraints.tightFor(
                width: 48,
                height: 48,
              ),
              padding: EdgeInsets.zero,
              backgroundColor: primaryColor,
              foregroundColor: Colors.white,
            ),
            icon: const Icon(Icons.add),
          ),
        ],
      ),
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final priceColumn = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              quantityCount > 0 ? 'Your total' : 'Price',
              style: TextStyle(color: colors.onSurfaceVariant, fontSize: 14),
            ),
            const SizedBox(height: 5),
            Text(
              formatPaisa(price),
              maxLines: 1,
              softWrap: false,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.dmSerifDisplay(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: primaryColor,
              ),
            ),
          ],
        );
        if (constraints.maxWidth < 320) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    quantityCount > 0 ? 'Your total' : 'Price',
                    style: TextStyle(
                      color: colors.onSurfaceVariant,
                      fontSize: 14,
                    ),
                  ),
                  quantitySelector,
                ],
              ),
              const SizedBox(height: 6),
              Text(
                formatPaisa(price),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.dmSerifDisplay(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: primaryColor,
                ),
              ),
            ],
          );
        }
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(child: priceColumn),
            const SizedBox(width: 12),
            quantitySelector,
          ],
        );
      },
    );
  }
}
