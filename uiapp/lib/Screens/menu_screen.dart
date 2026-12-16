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
import 'package:uiapp/models/app_settings.dart';
import 'package:uiapp/models/food_model.dart';
import 'package:uiapp/models/menu_filter.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final TextEditingController _searchController = TextEditingController();
  String _selectedCategory = 'All';
  MenuFilters _filters = const MenuFilters();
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

  Future<void> _showFilterOptions() async {
    var minimumRating = _filters.minimumRating;
    var maximumPriceInPaisa = _filters.maximumPriceInPaisa;
    var dietaryTag = _filters.dietaryTag;
    var sort = _filters.sort;
    final selected = await showModalBottomSheet<MenuFilters>(
      context: context,
      showDragHandle: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      isScrollControlled: true,
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(22, 8, 22, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Tune your menu',
                  style: GoogleFonts.dmSerifDisplay(fontSize: 24),
                ),
                const SizedBox(height: 16),
                _filterHeading('Sort by'),
                Wrap(
                  spacing: 8,
                  children: [
                    for (final option in MenuSort.values)
                      ChoiceChip(
                        label: Text(_sortLabel(option)),
                        selected: sort == option,
                        onSelected: (_) =>
                            setModalState(() => sort = option),
                      ),
                  ],
                ),
                const SizedBox(height: 14),
                _filterHeading('Minimum rating'),
                Wrap(
                  spacing: 8,
                  children: [
                    for (final rating in [0.0, 4.5, 4.8])
                      ChoiceChip(
                        label: Text(rating == 0 ? 'Any' : '$rating+'),
                        selected: minimumRating == rating,
                        onSelected: (_) =>
                            setModalState(() => minimumRating = rating),
                      ),
                  ],
                ),
                const SizedBox(height: 14),
                _filterHeading('Price per dish'),
                Wrap(
                  spacing: 8,
                  children: [
                    for (final price in [null, 40000, 70000, 100000])
                      ChoiceChip(
                        label: Text(
                          price == null
                              ? 'Any'
                              : 'Up to Rs. ${price ~/ 100}',
                        ),
                        selected: maximumPriceInPaisa == price,
                        onSelected: (_) => setModalState(
                          () => maximumPriceInPaisa = price,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 14),
                _filterHeading('Dietary preference'),
                Wrap(
                  spacing: 8,
                  children: [
                    for (final tag in [
                      null,
                      'Vegetarian',
                      'Vegan',
                      'Pescatarian',
                      'Cooked',
                      'Spicy',
                    ])
                      ChoiceChip(
                        label: Text(tag ?? 'Any'),
                        selected: dietaryTag == tag,
                        onSelected: (_) =>
                            setModalState(() => dietaryTag = tag),
                      ),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    TextButton(
                      onPressed: () => setModalState(() {
                        minimumRating = 0;
                        maximumPriceInPaisa = null;
                        dietaryTag = null;
                        sort = MenuSort.popular;
                      }),
                      child: const Text('Reset'),
                    ),
                    const Spacer(),
                    FilledButton(
                      onPressed: () => Navigator.pop(
                        context,
                        MenuFilters(
                          minimumRating: minimumRating,
                          maximumPriceInPaisa: maximumPriceInPaisa,
                          dietaryTag: dietaryTag,
                          sort: sort,
                        ),
                      ),
                      child: const Text('Apply filters'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
    if (selected != null && mounted) {
      setState(() => _filters = selected);
    }
  }

  Widget _filterHeading(String title) => Padding(
        padding: const EdgeInsets.only(bottom: 7),
        child: Text(
          title,
          style: GoogleFonts.dmSans(fontWeight: FontWeight.w700),
        ),
      );

  String _sortLabel(MenuSort sort) => switch (sort) {
        MenuSort.popular => 'Popular',
        MenuSort.priceAscending => 'Price: low to high',
        MenuSort.topRated => 'Top rated',
      };

  Future<void> _showDeliveryLocation() {
    final settings = context.read<AppSettings>();
    var selectedCity = settings.deliveryCity;
    return showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      isScrollControlled: true,
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => SafeArea(
          child: SingleChildScrollView(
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
                    'Choose a demo location. Delivery availability is not checked.',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 12),
                  for (final city in ['Karachi', 'Lahore', 'Islamabad'])
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(
                        Icons.location_on_outlined,
                        color: primaryColor,
                      ),
                      title: Text(city),
                      subtitle: const Text('Pakistan · Demo location'),
                      trailing: selectedCity == city
                          ? const Icon(
                              Icons.check_circle,
                              color: primaryColor,
                            )
                          : null,
                      onTap: () => setModalState(() => selectedCity = city),
                    ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () {
                        settings.setDeliveryCity(selectedCity);
                        Navigator.pop(context);
                      },
                      child: const Text('Use this demo location'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final shop = context.watch<ShopModels>();
    final settings = context.watch<AppSettings>();
    final colors = Theme.of(context).colorScheme;
    final categories = <String>{
      'All',
      ...shop.foodMenu.map((food) => food.category),
    }.toList();
    final foods = filterMenu(
      menu: shop.foodMenu,
      query: _searchQuery,
      category: _selectedCategory,
      filters: _filters,
    );
    final hasActiveFilters = _searchQuery.isNotEmpty ||
        _selectedCategory != 'All' ||
        !_filters.isDefault;

    final featuredFood = shop.foodMenu.isEmpty ? null : shop.foodMenu.first;

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: colors.surface,
      drawer: Drawer(
        backgroundColor: colors.surface,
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
                          'Sushi Orbit',
                          style: GoogleFonts.dmSans(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: colors.onSurface,
                          ),
                        ),
                        Text(
                          'A little joy, rolled fresh',
                          style: TextStyle(color: colors.onSurfaceVariant),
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
        location: settings.deliveryCity,
        subtitle: 'Demo delivery area',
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
                color: colors.onSurface,
              ),
            ),
            const SizedBox(height: 20),
            _featuredCard(featuredFood),
            const SizedBox(height: 13),
            _passportBanner(shop),
            const SizedBox(height: 18),
            SearchBarWidget(
              controller: _searchController,
              hintText: 'Search rolls, rice, seafood...',
              onChanged: (value) => setState(() => _searchQuery = value),
              onFilterTap: _showFilterOptions,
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
                        color: colors.onSurface,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${foods.length} delicious ${foods.length == 1 ? 'choice' : 'choices'} · ${_sortLabel(_filters.sort)}',
                      style: TextStyle(
                        color: colors.onSurfaceVariant,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                IconButton(
                  tooltip: 'Filters and sort',
                  onPressed: _showFilterOptions,
                  icon: const Icon(Icons.tune_rounded),
                ),
              ],
            ),
            if (hasActiveFilters)
              Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  onPressed: () {
                    _searchController.clear();
                    setState(() {
                      _searchQuery = '';
                      _selectedCategory = 'All';
                      _filters = const MenuFilters();
                    });
                  },
                  icon: const Icon(Icons.close, size: 15),
                  label: const Text('Clear filters'),
                ),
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
            _omakaseCard(context),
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
    final colors = Theme.of(context).colorScheme;
    return ListTile(
      leading: Icon(icon, color: colors.onSurfaceVariant),
      title: Text(
        title,
        style: GoogleFonts.dmSans(
          fontWeight: FontWeight.w600,
          color: colors.onSurface,
        ),
      ),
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
    final colors = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 34),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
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
            style: TextStyle(color: colors.onSurfaceVariant, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _passportBanner(ShopModels shop) {
    final colors = Theme.of(context).colorScheme;
    return Material(
      color: colors.surfaceContainerLow,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () => Navigator.pushNamed(context, '/profile_screen'),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 13),
          child: Row(
            children: [
              const Icon(Icons.auto_awesome, color: primaryColor),
              const SizedBox(width: 11),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Sushi Passport',
                      style: GoogleFonts.dmSans(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${shop.passportStamps}/${ShopModels.passportStampsPerReward} session stamps · demo progress',
                      style: GoogleFonts.dmSans(
                        color: colors.onSurfaceVariant,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: 46,
                child: LinearProgressIndicator(
                  value: shop.passportStamps /
                      ShopModels.passportStampsPerReward,
                  minHeight: 6,
                  borderRadius: BorderRadius.circular(99),
                ),
              ),
              const SizedBox(width: 8),
              Icon(Icons.chevron_right, color: colors.onSurfaceVariant),
            ],
          ),
        ),
      ),
    );
  }

  Widget _omakaseCard(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Material(
      color: colors.secondaryContainer,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => Navigator.pushNamed(context, '/omakase_screen'),
        child: Padding(
          padding: const EdgeInsets.all(17),
          child: Row(
            children: [
              Container(
                height: 42,
                width: 42,
                decoration: BoxDecoration(
                  color: colors.surface.withValues(alpha: 0.75),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(Icons.blur_circular, color: colors.primary),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Omakase Orbit',
                      style: GoogleFonts.dmSans(
                        fontWeight: FontWeight.w700,
                        color: colors.onSecondaryContainer,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      'Answer a few questions for a tiny tasting set.',
                      style: TextStyle(
                        color: colors.onSecondaryContainer.withValues(
                          alpha: 0.75,
                        ),
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_rounded,
                color: colors.onSecondaryContainer,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
