import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/product_data.dart';
import '../models/category.dart';
import '../providers/products_provider.dart';
import '../providers/language_provider.dart';
import '../utils/app_text.dart';
import '../widgets/banner_carousel.dart';
import '../widgets/product_card.dart';
import 'search_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final products = ref.watch(productsProvider);
    final lang = ref.watch(languageProvider);
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 52,
        title: const Text(
          'khmer24',
          style: TextStyle(
            fontWeight: FontWeight.w900,
            fontSize: 23,
            fontStyle: FontStyle.italic,
            letterSpacing: -1,
          ),
        ),
        actions: [
          IconButton(
            tooltip: appText(ref, 'language'),
            onPressed: () => _chooseLanguage(context, ref),
            icon: const Icon(Icons.language),
          ),
          IconButton(
            tooltip: 'QR',
            onPressed: () => _message(context, 'QR scanner demo'),
            icon: const Icon(Icons.qr_code_scanner),
          ),
          IconButton(
            onPressed: () => _openSearch(context, autofocus: true),
            icon: const Icon(Icons.search),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () =>
            Future<void>.delayed(const Duration(milliseconds: 600)),
        child: CustomScrollView(
          slivers: [
            // Search bar
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
                child: InkWell(
                  onTap: () => _openSearch(context, autofocus: true),
                  child: Container(
                    height: 42,
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    decoration: BoxDecoration(
                      color: scheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(7),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.search, color: scheme.onSurfaceVariant),
                        const SizedBox(width: 9),
                        Text(
                          appText(ref, 'search'),
                          style: TextStyle(color: scheme.onSurfaceVariant),
                        ),
                        const Spacer(),
                        Icon(
                          Icons.tune,
                          color: scheme.onSurfaceVariant,
                          size: 19,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // Banner
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(5),
                  child: const BannerCarousel(images: bannerImages),
                ),
              ),
            ),

            // Categories (centered)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 14, 12, 4),
                child: LayoutBuilder(
                  builder: (context, constraints) => Wrap(
                    alignment: WrapAlignment.center,
                    runSpacing: 14,
                    children: [
                      for (final c in categories)
                        SizedBox(
                          width: constraints.maxWidth / 5,
                          child: _CategoryItem(category: c, lang: lang),
                        ),
                    ],
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Container(
                height: 7,
                margin: const EdgeInsets.only(top: 10),
                color: scheme.surfaceContainerHighest.withValues(alpha: .55),
              ),
            ),

            // Nearby
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        '◉  ${appText(ref, 'nearby')} · កណ្តាល 3',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () => _openSearch(context),
                      child: Text(appText(ref, 'viewMore')),
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 225,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  itemCount: products.length > 6 ? 6 : products.length,
                  itemBuilder: (_, i) => SizedBox(
                    width: 175,
                    child: Padding(
                      padding: const EdgeInsets.only(right: 9),
                      child: ProductCard(product: products[i]),
                    ),
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Container(
                height: 7,
                margin: const EdgeInsets.only(top: 12),
                color: scheme.surfaceContainerHighest.withValues(alpha: .55),
              ),
            ),

            // Latest ads
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        appText(ref, 'latest'),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 17,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => _openSearch(context),
                      icon: const Icon(Icons.grid_view),
                    ),
                    IconButton(
                      onPressed: () => _openSearch(context),
                      icon: const Icon(Icons.view_list),
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(10, 0, 10, 16),
              sliver: SliverGrid.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 9,
                  crossAxisSpacing: 9,
                  childAspectRatio: .68,
                ),
                itemCount: products.length,
                itemBuilder: (_, i) => ProductCard(product: products[i]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openSearch(BuildContext context, {bool autofocus = false}) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => SearchScreen(autofocus: autofocus)),
    );
  }

  void _message(BuildContext context, String value) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(value)));
  }

  void _chooseLanguage(BuildContext context, WidgetRef ref) {
    final lang = ref.read(languageProvider);
    showModalBottomSheet<void>(
      context: context,
      builder: (ctx) => SafeArea(
        child: RadioGroup<String>(
          groupValue: lang,
          onChanged: (v) {
            if (v != null) {
              ref.read(languageProvider.notifier).setLanguage(v);
            }
            Navigator.pop(ctx);
          },
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  textFor(lang, 'chooseLanguage'),
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              for (final item in const [
                ('en', '🇬🇧', 'English'),
                ('km', '🇰🇭', 'ខ្មែរ'),
                ('zh', '🇨🇳', '中文'),
                ('ko', '🇰🇷', '한국어'),
              ])
                RadioListTile<String>(
                  value: item.$1,
                  title: Text('${item.$2}  ${item.$3}'),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CategoryItem extends StatelessWidget {
  final Category category;
  final String lang;

  const _CategoryItem({required this.category, required this.lang});

  static const _names = {
    'រថយន្ត': {'en': 'Cars and Vehicles', 'zh': '汽车', 'ko': '자동차'},
    'ម៉ូតូ': {'en': 'Motorbikes', 'zh': '摩托车', 'ko': '오토바이'},
    'ទូរស័ព្ទ': {'en': 'Phones & Tablets', 'zh': '手机和平板', 'ko': '휴대폰'},
    'កុំព្យូទ័រ': {'en': 'Computers & Accessories', 'zh': '电脑配件', 'ko': '컴퓨터'},
    'អចលនទ្រព្យ': {'en': 'House & Land', 'zh': '房屋土地', 'ko': '부동산'},
    'គ្រឿងសង្ហារិម': {'en': 'Furniture & Decor', 'zh': '家具', 'ko': '가구'},
    'សម្លៀកបំពាក់': {'en': 'Fashion & Beauty', 'zh': '时尚美容', 'ko': '패션'},
    'ការងារ': {'en': 'Jobs', 'zh': '工作', 'ko': '채용'},
    'សត្វចិញ្ចឹម': {'en': 'Pets', 'zh': '宠物', 'ko': '반려동물'},
    'សេវាកម្ម': {'en': 'Services', 'zh': '服务', 'ko': '서비스'},
  };

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final label = _names[category.name]?[lang] ?? category.name;

    return InkWell(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => SearchScreen(initialCategory: category.name),
        ),
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 23,
            backgroundColor: scheme.surfaceContainerHighest,
            child: Icon(category.icon, color: scheme.primary, size: 24),
          ),
          const SizedBox(height: 5),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 3),
            child: Text(
              label,
              maxLines: 2,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 10.5, height: 1.15),
            ),
          ),
        ],
      ),
    );
  }
}