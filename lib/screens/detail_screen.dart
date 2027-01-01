import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/product.dart';
import '../providers/auth_provider.dart';
import '../providers/cart_provider.dart';
import '../providers/favorites_provider.dart';
import '../utils/helpers.dart';
import '../widgets/app_image.dart';
import 'cart_screen.dart';
import 'chat_room_screen.dart';
import 'login_screen.dart';

class DetailScreen extends ConsumerWidget {
  final Product product;
  const DetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = product;
    final loggedIn = ref.watch(authProvider) != null;
    final isFav = loggedIn && ref.watch(favoritesProvider).contains(p.id);
    final inCart = loggedIn && ref.watch(cartProvider).contains(p.id);

    // Runs the action only after login
    Future<void> needLogin(VoidCallback action) async {
      final ok = await ensureLoggedIn(context, ref);
      if (ok && context.mounted) action();
    }

    void open(Widget page) => Navigator.of(context)
        .push(MaterialPageRoute(builder: (_) => page));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Details'),
        actions: [
          IconButton(
            onPressed: () => needLogin(
                () => ref.read(favoritesProvider.notifier).toggle(p.id)),
            icon: Icon(isFav ? Icons.favorite : Icons.favorite_border,
                color: isFav ? Colors.redAccent : null),
          ),
          IconButton(
            onPressed: () => needLogin(() => open(const CartScreen())),
            icon: const Icon(Icons.shopping_cart_outlined),
          ),
        ],
      ),
      body: ListView(
        children: [
          AspectRatio(aspectRatio: 1.15, child: AppImage(url: p.images.first)),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(p.title, style: Theme.of(context).textTheme.titleLarge),
                Text(
                  formatPrice(p.price),
                  style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: priceColor(context)),
                ),
                Text('${p.location} · ${p.condition}'),
                const Divider(height: 32),
                Text(p.description),
                const Divider(height: 32),
                Text('${p.seller}  ·  ${p.phone}'),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: () => needLogin(() {
                    if (ref.read(cartProvider).contains(p.id)) {
                      open(const CartScreen());
                    } else {
                      ref.read(cartProvider.notifier).add(p.id);
                    }
                  }),
                  icon: const Icon(Icons.add_shopping_cart),
                  label: Text(inCart ? 'View cart' : 'Add to cart'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => needLogin(
                      () => open(ChatRoomScreen(name: p.seller))),
                  icon: const Icon(Icons.chat_bubble_outline),
                  label: const Text('Chat'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}