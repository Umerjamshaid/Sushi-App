import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:uiapp/models/Shop_models.dart';
import 'package:uiapp/models/app_settings.dart';
import 'package:uiapp/models/order_model.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Consumer2<AppSettings, ShopModels>(
      builder: (context, settings, shop, child) => Scaffold(
        backgroundColor: colors.surface,
        appBar: AppBar(
          title: Text(
            'YOUR LITTLE CORNER',
            style: GoogleFonts.dmSans(
              fontSize: 12,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.4,
            ),
          ),
          centerTitle: true,
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(22, 8, 22, 28),
          children: [
            Container(
              padding: const EdgeInsets.all(19),
              decoration: BoxDecoration(
                color: colors.surfaceContainerLow,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Row(
                children: [
                  Container(
                    width: 58,
                    height: 58,
                    decoration: BoxDecoration(
                      color: colors.primaryContainer,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Icon(
                      Icons.ramen_dining,
                      color: colors.onPrimaryContainer,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          settings.recipientName.isEmpty
                              ? 'Sushi explorer'
                              : settings.recipientName,
                          style: GoogleFonts.dmSans(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          'A fresh start, one roll at a time.',
                          style: GoogleFonts.dmSans(
                            color: colors.onSurfaceVariant,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            _passportCard(context, shop),
            const SizedBox(height: 25),
            Text(
              'Your details',
              style: GoogleFonts.dmSans(
                fontSize: 17,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 7),
            Card(
              color: colors.surfaceContainerLow,
              child: ListTile(
                leading: const Icon(Icons.location_on_outlined),
                title: const Text('Delivery details'),
                subtitle: Text(
                  settings.deliveryAddress.isEmpty
                      ? 'Add a name, phone, and address'
                      : settings.deliveryAddress,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () =>
                    Navigator.pushNamed(context, '/delivery_details_screen'),
              ),
            ),
            Card(
              color: colors.surfaceContainerLow,
              child: ListTile(
                leading: const Icon(Icons.favorite_border),
                title: const Text('Saved dishes'),
                subtitle: Text(
                  '${shop.favorites.length} ${shop.favorites.length == 1 ? 'favorite' : 'favorites'}',
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.pushNamed(context, '/favorites_screen'),
              ),
            ),
            Card(
              color: colors.surfaceContainerLow,
              child: ListTile(
                leading: const Icon(Icons.receipt_long_outlined),
                title: const Text('Latest demo order'),
                subtitle: Text(
                  shop.latestOrder == null
                      ? 'No demo orders yet'
                      : 'Order #${_shortOrderId(shop.latestOrder!.id)} · ${shop.latestOrder!.status.label}',
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: shop.latestOrder == null
                    ? null
                    : () => Navigator.pushNamed(
                          context,
                          '/order_tracking_screen',
                        ),
              ),
            ),
            const SizedBox(height: 23),
            Text(
              'App preferences',
              style: GoogleFonts.dmSans(
                fontSize: 17,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 7),
            Card(
              color: colors.surfaceContainerLow,
              child: SwitchListTile(
                secondary: const Icon(Icons.dark_mode_outlined),
                title: const Text('Dark mode'),
                subtitle: const Text('Applies throughout the app'),
                value: settings.isDarkMode,
                onChanged: settings.setDarkMode,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Preferences, passport stamps, and orders are held locally for this demo session and reset when the app restarts.',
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
  }

  Widget _passportCard(BuildContext context, ShopModels shop) {
    final colors = Theme.of(context).colorScheme;
    final stamps = shop.passportStamps;
    return Container(
      padding: const EdgeInsets.all(19),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF29382D), Color(0xFF3D5843)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.auto_awesome, color: Color(0xFFE9CB8A)),
              const SizedBox(width: 9),
              Text(
                'Sushi Passport',
                style: GoogleFonts.dmSerifDisplay(
                  color: Colors.white,
                  fontSize: 21,
                ),
              ),
            ],
          ),
          const SizedBox(height: 7),
          Text(
            '$stamps of ${ShopModels.passportStampsPerReward} demo stamps · ${shop.passportRewardsEarned} demo ${shop.passportRewardsEarned == 1 ? 'reward' : 'rewards'} earned',
            style: GoogleFonts.dmSans(
              color: Colors.white70,
              fontSize: 11,
            ),
          ),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(99),
            child: LinearProgressIndicator(
              value: stamps / ShopModels.passportStampsPerReward,
              minHeight: 8,
              backgroundColor: Colors.white.withValues(alpha: 0.18),
              valueColor: AlwaysStoppedAnimation<Color>(
                colors.primaryFixed,
              ),
            ),
          ),
          const SizedBox(height: 9),
          Text(
            stamps == 0
                ? 'Your next local demo stamp starts with your next order.'
                : '${ShopModels.passportStampsPerReward - stamps} more ${ShopModels.passportStampsPerReward - stamps == 1 ? 'stamp' : 'stamps'} until a demo reward.',
            style: GoogleFonts.dmSans(
              color: Colors.white70,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }

  String _shortOrderId(String id) =>
      id.length > 6 ? id.substring(id.length - 6) : id;
}
