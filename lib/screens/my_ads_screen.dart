import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/products_provider.dart';
import '../utils/helpers.dart';
import '../widgets/app_image.dart';
import 'detail_screen.dart';
import 'post_ad_screen.dart';

class MyAdsScreen extends ConsumerWidget {
  const MyAdsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mine = ref.watch(productsProvider).where((p) => p.isOwn).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('ការផ្សាយរបស់ខ្ញុំ')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const PostAdScreen()),
        ),
        icon: const Icon(Icons.add),
        label: const Text('ផ្សាយទំនិញ'),
      ),
      body: mine.isEmpty
          ? const Center(child: Text('អ្នកមិនទាន់មានការផ្សាយទេ'))
          : ListView.builder(
              padding: const EdgeInsets.fromLTRB(8, 8, 8, 80),
              itemCount: mine.length,
              itemBuilder: (context, i) {
                final p = mine[i];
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
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () async {
                        final ok = await showDialog<bool>(
                          context: context,
                          builder: (ctx) => AlertDialog(
                            title: const Text('លុបការផ្សាយ?'),
                            content: Text(p.title),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(ctx, false),
                                child: const Text('បោះបង់'),
                              ),
                              FilledButton(
                                onPressed: () => Navigator.pop(ctx, true),
                                child: const Text('លុប'),
                              ),
                            ],
                          ),
                        );
                        if (ok == true) {
                          ref.read(productsProvider.notifier).remove(p.id);
                        }
                      },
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
