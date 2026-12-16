import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:uiapp/Themes/Colors.dart';
import 'package:uiapp/models/Shop_models.dart';
import 'package:uiapp/models/food_model.dart';
import 'package:uiapp/models/money.dart';
import 'package:uiapp/models/omakase_recommender.dart';

class OmakaseScreen extends StatefulWidget {
  const OmakaseScreen({super.key});

  @override
  State<OmakaseScreen> createState() => _OmakaseScreenState();
}

class _OmakaseScreenState extends State<OmakaseScreen> {
  static const _recommender = OmakaseRecommender();
  bool _cookedOnly = false;
  bool _vegetarianOnly = false;
  bool _preferSpicy = false;
  bool _adventurous = false;
  int _budgetInPaisa = 100000;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final shop = context.watch<ShopModels>();
    final recommendations = _recommender.recommend(
      shop.foodMenu,
      OmakasePreferences(
        cookedOnly: _cookedOnly,
        vegetarianOnly: _vegetarianOnly,
        preferSpicy: _preferSpicy,
        adventurous: _adventurous,
        budgetInPaisa: _budgetInPaisa,
      ),
    );
    final tastingTotal = recommendations.fold<int>(
      0,
      (total, food) => total + food.priceInPaisa,
    );

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        title: Text(
          'OMAKASE ORBIT',
          style: GoogleFonts.dmSans(
            fontSize: 13,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.3,
          ),
        ),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(22, 8, 22, 32),
        children: [
          Container(
            padding: const EdgeInsets.all(21),
            decoration: BoxDecoration(
              color: const Color(0xFF242C25),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Row(
              children: [
                SizedBox(
                  width: 76,
                  height: 76,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: 66,
                        height: 66,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white24),
                        ),
                      ),
                      Container(
                        width: 43,
                        height: 43,
                        decoration: BoxDecoration(
                          color: primaryColor.withValues(alpha: 0.25),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.ramen_dining,
                          color: Color(0xFFF7A58D),
                        ),
                      ),
                      const Positioned(
                        right: 7,
                        top: 9,
                        child: Icon(
                          Icons.auto_awesome,
                          size: 15,
                          color: Color(0xFFE9CB8A),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Your tiny tasting adventure',
                        style: GoogleFonts.dmSerifDisplay(
                          color: Colors.white,
                          fontSize: 21,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        'Tell us your mood. The local demo guide will make a set.',
                        style: GoogleFonts.dmSans(
                          color: Colors.white70,
                          fontSize: 12,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          _question(
            title: 'What kind of bite?',
            subtitle: 'Keep it familiar or surprise me.',
            child: Wrap(
              spacing: 8,
              children: [
                _choice(
                  'Classic',
                  selected: !_adventurous,
                  onSelected: () => setState(() => _adventurous = false),
                ),
                _choice(
                  'A little adventurous',
                  selected: _adventurous,
                  onSelected: () => setState(() => _adventurous = true),
                ),
              ],
            ),
          ),
          _question(
            title: 'Anything you’d like us to know?',
            subtitle: 'These are demo tags, not an allergy guarantee.',
            child: Wrap(
              spacing: 8,
              children: [
                _choice(
                  'Cooked only',
                  selected: _cookedOnly,
                  onSelected: () =>
                      setState(() => _cookedOnly = !_cookedOnly),
                ),
                _choice(
                  'Vegetarian',
                  selected: _vegetarianOnly,
                  onSelected: () =>
                      setState(() => _vegetarianOnly = !_vegetarianOnly),
                ),
              ],
            ),
          ),
          _question(
            title: 'A little heat?',
            subtitle: 'We’ll lean mild or spicy in the ranking.',
            child: Wrap(
              spacing: 8,
              children: [
                _choice(
                  'Mild',
                  selected: !_preferSpicy,
                  onSelected: () => setState(() => _preferSpicy = false),
                ),
                _choice(
                  'Bring the heat',
                  selected: _preferSpicy,
                  onSelected: () => setState(() => _preferSpicy = true),
                ),
              ],
            ),
          ),
          _question(
            title: 'Set your tasting budget',
            subtitle: 'Maximum for the whole recommended set.',
            child: Wrap(
              spacing: 8,
              children: [
                for (final budget in [70000, 100000, 150000])
                  _choice(
                    formatPaisa(budget),
                    selected: _budgetInPaisa == budget,
                    onSelected: () => setState(() => _budgetInPaisa = budget),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Your orbit',
                style: GoogleFonts.dmSans(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                '${recommendations.length} ${recommendations.length == 1 ? 'pick' : 'picks'}',
                style: GoogleFonts.dmSans(
                  color: colors.onSurfaceVariant,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          const SizedBox(height: 11),
          if (recommendations.isEmpty)
            _noRecommendations()
          else
            for (final food in recommendations) _recommendationTile(food),
          if (recommendations.isNotEmpty) ...[
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Tasting set total',
                  style: GoogleFonts.dmSans(fontWeight: FontWeight.w700),
                ),
                Text(
                  _formatPaisa(tastingTotal),
                  style: GoogleFonts.dmSans(
                    fontWeight: FontWeight.w800,
                    color: colors.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
            SizedBox(
              height: 52,
              child: FilledButton.icon(
                onPressed: () {
                  for (final food in recommendations) {
                    shop.addToCart(food);
                  }
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        '${recommendations.length} demo picks added to your cart.',
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.add_shopping_cart_rounded),
                label: const Text('Add tasting set to cart'),
              ),
            ),
          ],
          const SizedBox(height: 14),
          Text(
            'Omakase Orbit is a local, rule-based demo—not AI, restaurant inventory, or medical dietary advice.',
            style: GoogleFonts.dmSans(
              fontSize: 11,
              height: 1.45,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Widget _question({
    required String title,
    required String subtitle,
    required Widget child,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 19),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.dmSans(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 3),
          Text(
            subtitle,
            style: GoogleFonts.dmSans(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              fontSize: 11,
            ),
          ),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }

  Widget _choice(
    String label, {
    required bool selected,
    required VoidCallback onSelected,
  }) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onSelected(),
    );
  }

  Widget _recommendationTile(FoodModel food) {
    return Container(
      margin: const EdgeInsets.only(bottom: 9),
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(17),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              food.imagePath ?? '',
              width: 56,
              height: 56,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => const SizedBox(
                width: 56,
                height: 56,
                child: Icon(Icons.ramen_dining),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  food.name,
                  style: GoogleFonts.dmSans(fontWeight: FontWeight.w700),
                ),
                Text(
                  '${food.dietaryTags.join(' · ')} · ★ ${food.rating.toStringAsFixed(1)}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.dmSans(
                    fontSize: 10,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Text(
            food.formattedPrice,
            style: GoogleFonts.dmSans(
              fontWeight: FontWeight.w700,
              color: Theme.of(context).colorScheme.primary,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _noRecommendations() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(17),
      ),
      child: const Text(
        'No set fits those choices and budget yet. Try a bigger tasting budget or relax a preference.',
        textAlign: TextAlign.center,
      ),
    );
  }

  String _formatPaisa(int paisa) => formatPaisa(paisa);
}
