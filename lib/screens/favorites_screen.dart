import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/favorites_provider.dart';
import '../providers/products_provider.dart';
import '../utils/helpers.dart';
import '../widgets/app_image.dart';
import 'detail_screen.dart';

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favIds = ref.watch(favoritesProvider);
    final items = ref
        .watch(productsProvider)
        .where((p) => favIds.contains(p.id))
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('ទំនិញដែលចូលចិត្ត')),
      body: items.isEmpty
          ? const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.favorite_border, size: 64),
                  SizedBox(height: 8),
                  Text('មិនទាន់មានទំនិញចូលចិត្តទេ'),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: items.length,
              itemBuilder: (context, i) {
                final p = items[i];
                return Card(
                  child: ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: AppImage(url: p.cover, width: 56, height: 56),
                    ),
                    title: Text(p.title, maxLines: 1),
                    subtitle: Text(
                      formatPrice(p.price),
                      style: TextStyle(
                        color: priceColor(context),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.favorite, color: Colors.red),
                      onPressed: () =>
                          ref.read(favoritesProvider.notifier).toggle(p.id),
                    ),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => DetailScreen(product: p),
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
