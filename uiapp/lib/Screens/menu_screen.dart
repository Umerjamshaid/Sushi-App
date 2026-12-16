import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:uiapp/Components/category_chips.dart';
import 'package:uiapp/Components/food_tittle.dart';
import 'package:uiapp/Components/menu_app_bar.dart';
import 'package:uiapp/Components/search_bar_widget.dart';
import 'package:uiapp/Screens/Food_detail_Screen.dart';
import 'package:uiapp/Themes/Colors.dart';
import 'package:uiapp/models/Shop_models.dart';
import 'package:uiapp/models/food_model.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final TextEditingController _searchController = TextEditingController();
  String _selectedCategory = 'All';
  String _sortMode = 'Popular';
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openFood(FoodModel food) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => FoodDetailScreen(food: food)),
    );
  }

  Future<void> _showSortOptions() async {
    final selected = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      backgroundColor: surfaceColor,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const ListTile(
              title: Text('Sort the menu'),
              subtitle: Text('Choose how dishes are shown'),
            ),
            for (final option in ['Popular', 'Price: low to high', 'Top rated'])
              ListTile(
                title: Text(option),
                trailing: _sortMode == option
                    ? const Icon(Icons.check, color: primaryColor)
                    : null,
                onTap: () => Navigator.pop(context, option),
              ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
    if (selected != null && mounted) {
      setState(() => _sortMode = selected);
    }
  }

  Future<void> _showDeliveryLocation() {
    return showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      backgroundColor: surfaceColor,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Delivery location',
                style: GoogleFonts.dmSans(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Your current delivery area',
                style: TextStyle(color: Colors.grey[600]),
              ),
              const SizedBox(height: 18),
              const ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(Icons.location_on_outlined, color: primaryColor),
                title: Text('Karachi'),
                subtitle: Text('Pakistan · Demo location'),
                trailing: Icon(Icons.check_circle, color: primaryColor),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Done'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final shop = context.watch<ShopModels>();
    final categories = <String>{
      'All',
      ...shop.foodMenu.map((food) => food.category),
    }.toList();
    final foods = shop.foodMenu.where((food) {
      final matchesCategory =
          _selectedCategory == 'All' || food.category == _selectedCategory;
      final query = _searchQuery.trim().toLowerCase();
      final matchesQuery = query.isEmpty ||
          food.name.toLowerCase().contains(query) ||
          food.category.toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList();

    switch (_sortMode) {
      case 'Price: low to high':
        foods.sort((a, b) => a.priceInCents.compareTo(b.priceInCents));
        break;
      case 'Top rated':
        foods.sort(
          (a, b) => (double.tryParse(b.rating) ?? 0)
              .compareTo(double.tryParse(a.rating) ?? 0),
        );
        break;
    }

    final featuredFood = shop.foodMenu.isEmpty ? null : shop.foodMenu.first;

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: const Color(0xFFF8F7F3),
      drawer: Drawer(
        backgroundColor: const Color(0xFFF8F7F3),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 28),
                child: Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: primaryColor.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(Icons.ramen_dining, color: primaryColor),
                    ),
                    const SizedBox(width: 14),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Sushi Man',
                          style: GoogleFonts.dmSans(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          'A little joy, rolled fresh',
                          style: TextStyle(color: Colors.grey[600]),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const Divider(height: 1),
              _drawerItem(
                icon: Icons.restaurant_menu,
                title: 'Explore menu',
                onTap: () => Navigator.pop(context),
              ),
              _drawerItem(
                icon: Icons.person_outline,
                title: 'Profile & settings',
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, '/profile_screen');
                },
              ),
              _drawerItem(
                icon: Icons.favorite_border,
                title: 'Saved dishes',
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, '/favorites_screen');
                },
              ),
              _drawerItem(
                icon: Icons.receipt_long_outlined,
                title: 'Track an order',
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, '/order_tracking_screen');
                },
              ),
            ],
          ),
        ),
      ),
      appBar: MenuAppBar(
        location: 'Karachi',
        subtitle: 'Delivering to you',
        cartCount: shop.cartItemCount,
        onMenuTap: () => _scaffoldKey.currentState?.openDrawer(),
        onCartTap: () => Navigator.pushNamed(context, '/cart_screen'),
        onLocationTap: _showDeliveryLocation,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(22, 12, 22, 30),
          children: [
            Text(
              'GOOD FOOD, GOOD MOOD',
              style: GoogleFonts.dmSans(
                fontSize: 11,
                letterSpacing: 1.8,
                fontWeight: FontWeight.w700,
                color: primaryColor,
              ),
            ),
            const SizedBox(height: 7),
            Text(
              'What sounds good?',
              style: GoogleFonts.dmSerifDisplay(
                fontSize: 32,
                color: const Color(0xFF20231F),
              ),
            ),
            const SizedBox(height: 20),
            _featuredCard(featuredFood),
            const SizedBox(height: 22),
            SearchBarWidget(
              controller: _searchController,
              hintText: 'Search rolls, rice, seafood...',
              onChanged: (value) => setState(() => _searchQuery = value),
              onFilterTap: _showSortOptions,
            ),
            const SizedBox(height: 22),
            SizedBox(
              height: 42,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(width: 9),
                itemBuilder: (context, index) {
                  final category = categories[index];
                  return CategoryChip(
                    text: category,
                    isSelected: _selectedCategory == category,
                    onTap: () => setState(() => _selectedCategory = category),
                  );
                },
              ),
            ),
            const SizedBox(height: 26),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _selectedCategory == 'All'
                          ? 'Made for this moment'
                          : _selectedCategory,
                      style: GoogleFonts.dmSans(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF20231F),
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${foods.length} delicious ${foods.length == 1 ? 'choice' : 'choices'}',
                      style: TextStyle(color: Colors.grey[600], fontSize: 13),
                    ),
                  ],
                ),
                Text(
                  _sortMode,
                  style: GoogleFonts.dmSans(
                    color: Colors.grey[600],
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 13),
            if (foods.isEmpty)
              _emptyMenu()
            else
              SizedBox(
                height: 236,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: foods.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(width: 12),
                  itemBuilder: (context, index) => FoodTittle(
                    food: foods[index],
                    onTap: () => _openFood(foods[index]),
                  ),
                ),
              ),
            const SizedBox(height: 22),
            _omakaseCard(featuredFood),
          ],
        ),
      ),
    );
  }

  Widget _drawerItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFF555A52)),
      title: Text(title, style: GoogleFonts.dmSans(fontWeight: FontWeight.w600)),
      onTap: onTap,
    );
  }

  Widget _featuredCard(FoodModel? food) {
    return Material(
      color: const Color(0xFF242C25),
      borderRadius: BorderRadius.circular(24),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: food == null ? null : () => _openFood(food),
        child: SizedBox(
          height: 186,
          child: Stack(
            children: [
              Positioned(
                right: -17,
                bottom: -34,
                child: Transform.rotate(
                  angle: -0.12,
                  child: Image.asset(
                    food?.imagePath ?? 'lib/images/sushi.png',
                    height: 205,
                    width: 205,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) => const Icon(
                      Icons.ramen_dining,
                      size: 150,
                      color: Colors.white24,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(21),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Text(
                        'THE CHEF’S PICK',
                        style: GoogleFonts.dmSans(
                          color: Colors.white,
                          fontSize: 9,
                          letterSpacing: 1.3,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(height: 13),
                    SizedBox(
                      width: 175,
                      child: Text(
                        'A little joy\nin every roll.',
                        style: GoogleFonts.dmSerifDisplay(
                          color: Colors.white,
                          fontSize: 26,
                          height: 1.05,
                        ),
                      ),
                    ),
                    const SizedBox(height: 9),
                    Text(
                      'Freshly made, never rushed',
                      style: GoogleFonts.dmSans(
                        color: Colors.white70,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              if (food != null)
                Positioned(
                  right: 15,
                  top: 15,
                  child: Icon(
                    Icons.arrow_outward_rounded,
                    color: Colors.white.withValues(alpha: 0.8),
                    size: 19,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _emptyMenu() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 34),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          const Icon(Icons.search_off_rounded, size: 32, color: primaryColor),
          const SizedBox(height: 10),
          Text(
            'No dishes found',
            style: GoogleFonts.dmSans(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 4),
          Text(
            'Try another search or choose a different category.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey[600], fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _omakaseCard(FoodModel? food) {
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: const Color(0xFFECEFE7),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            height: 42,
            width: 42,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(Icons.auto_awesome, color: primaryColor),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Let the chef surprise you',
                  style: GoogleFonts.dmSans(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 3),
                Text(
                  'Start with today’s favorite.',
                  style: TextStyle(color: Colors.grey[700], fontSize: 12),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: 'Open chef’s pick',
            onPressed: food == null ? null : () => _openFood(food),
            icon: const Icon(Icons.arrow_forward_rounded),
          ),
        ],
      ),
    );
  }
}
