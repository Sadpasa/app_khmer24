import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/cart_provider.dart';
import '../providers/products_provider.dart';
import '../utils/helpers.dart';
import '../widgets/app_image.dart';

class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ids = ref.watch(cartProvider);
    final items =
        ref.watch(productsProvider).where((p) => ids.contains(p.id)).toList();
    final total = items.fold<double>(0, (sum, p) => sum + p.price);

    return Scaffold(
      appBar: AppBar(title: const Text('My Cart')),
      body: items.isEmpty
          ? const Center(child: Text('Your cart is empty'))
          : ListView(
              padding: const EdgeInsets.all(12),
              children: [
                for (final p in items)
                  Card(
                    child: ListTile(
                      leading: AppImage(url: p.images.first, width: 56, height: 56),
                      title: Text(p.title),
                      subtitle: Text(formatPrice(p.price)),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () =>
                            ref.read(cartProvider.notifier).remove(p.id),
                      ),
                    ),
                  ),
              ],
            ),
      bottomNavigationBar: items.isEmpty
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: FilledButton(
                  onPressed: () {
                    ref.read(cartProvider.notifier).clear();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Order placed (demo)')),
                    );
                  },
                  child: Text('Checkout  ${formatPrice(total)}'),
                ),
              ),
            ),
    );
  }
}