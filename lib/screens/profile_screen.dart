import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/auth_provider.dart';
import '../providers/cart_provider.dart';
import '../utils/app_text.dart';
import '../utils/tr.dart';
import 'cart_screen.dart';
import 'login_screen.dart';
import 'my_ads_screen.dart';
import 'post_ad_screen.dart';
import 'settings_screen.dart';
import 'user_profile_screen.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider);

    // Not logged in: show only the login button
    if (user == null) {
      return Scaffold(
        appBar: AppBar(title: Text(appText(ref, 'account'))),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircleAvatar(radius: 45, child: Icon(Icons.person, size: 50)),
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: () => ensureLoggedIn(context, ref),
                icon: const Icon(Icons.login),
                label: Text(appText(ref, 'login')),
              ),
            ],
          ),
        ),
      );
    }

    Widget tile(IconData icon, String title, Widget page) => Card(
          child: ListTile(
            leading: Icon(icon),
            title: Text(title),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.of(context)
                .push(MaterialPageRoute(builder: (_) => page)),
          ),
        );

    // Logged in: show the menu
    return Scaffold(
      appBar: AppBar(title: Text(appText(ref, 'account'))),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          tile(Icons.person, user.name, const UserProfileScreen()),
          tile(Icons.shopping_cart_outlined, tr(ref, 'My Cart'),
              const CartScreen()),
          tile(Icons.add_a_photo_outlined, tr(ref, 'Post Ad'),
              const PostAdScreen()),
          tile(Icons.list_alt, tr(ref, 'My Ads'), const MyAdsScreen()),
          tile(Icons.settings_outlined, tr(ref, 'Settings'),
              const SettingsScreen()),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: () {
              ref.read(cartProvider.notifier).clear();
              ref.read(authProvider.notifier).logout();
            },
            icon: const Icon(Icons.logout),
            label: Text(appText(ref, 'logout')),
          ),
        ],
      ),
    );
  }
}