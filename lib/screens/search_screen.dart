import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/product_data.dart';
import '../providers/products_provider.dart';
import '../utils/helpers.dart';
import '../utils/app_text.dart';
import '../widgets/product_card.dart';

enum SortBy { newest, priceLow, priceHigh }

class SearchScreen extends ConsumerStatefulWidget {
  final String? initialCategory;
  final bool autofocus;

  const SearchScreen({super.key, this.initialCategory, this.autofocus = false});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  String _query = '';
  String? _category;
  String? _location;
  RangeValues _range = const RangeValues(0, kMaxPrice);
  SortBy _sort = SortBy.newest;

  @override
  void initState() {
    super.initState();
    _category = widget.initialCategory;
  }

  void _openFilter() {
    var loc = _location;
    var range = _range;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheet) {
          final endText = range.end >= kMaxPrice
              ? 'មិនកំណត់'
              : formatPrice(range.end);
          return Padding(
            padding: EdgeInsets.fromLTRB(
              16,
              16,
              16,
              16 + MediaQuery.of(ctx).viewInsets.bottom,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('ទីតាំង', style: Theme.of(ctx).textTheme.titleMedium),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    for (final l in locations)
                      ChoiceChip(
                        label: Text(l),
                        selected: loc == l,
                        onSelected: (s) => setSheet(() => loc = s ? l : null),
                      ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  'តម្លៃ: ${formatPrice(range.start)} - $endText',
                  style: Theme.of(ctx).textTheme.titleMedium,
                ),
                RangeSlider(
                  values: range,
                  min: 0,
                  max: kMaxPrice,
                  onChanged: (v) => setSheet(() => range = v),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          setState(() {
                            _location = null;
                            _range = const RangeValues(0, kMaxPrice);
                          });
                          Navigator.pop(ctx);
                        },
                        child: const Text('កំណត់ឡើងវិញ'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton(
                        onPressed: () {
                          setState(() {
                            _location = loc;
                            _range = range;
                          });
                          Navigator.pop(ctx);
                        },
                        child: const Text('អនុវត្ត'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final all = ref.watch(productsProvider);

    final list = all.where((p) {
      if (_category != null && p.category != _category) return false;
      if (_location != null && p.location != _location) return false;
      if (p.price < _range.start) return false;
      if (_range.end < kMaxPrice && p.price > _range.end) return false;
      if (_query.isNotEmpty &&
          !p.title.toLowerCase().contains(_query.toLowerCase())) {
        return false;
      }
      return true;
    }).toList();

    switch (_sort) {
      case SortBy.newest:
        list.sort((a, b) => b.postedAt.compareTo(a.postedAt));
      case SortBy.priceLow:
        list.sort((a, b) => a.price.compareTo(b.price));
      case SortBy.priceHigh:
        list.sort((a, b) => b.price.compareTo(a.price));
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.initialCategory ?? appText(ref, 'search')),
        actions: [
          IconButton(
            onPressed: _openFilter,
            icon: const Icon(Icons.tune),
            tooltip: 'តម្រង',
          ),
          PopupMenuButton<SortBy>(
            icon: const Icon(Icons.sort),
            tooltip: 'តម្រៀប',
            onSelected: (s) => setState(() => _sort = s),
            itemBuilder: (_) => const [
              PopupMenuItem(value: SortBy.newest, child: Text('ថ្មីបំផុត')),
              PopupMenuItem(
                value: SortBy.priceLow,
                child: Text('តម្លៃ ទាប → ខ្ពស់'),
              ),
              PopupMenuItem(
                value: SortBy.priceHigh,
                child: Text('តម្លៃ ខ្ពស់ → ទាប'),
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
            child: TextField(
              autofocus: widget.autofocus,
              onChanged: (v) => setState(() => _query = v),
              decoration: InputDecoration(
                hintText: appText(ref, 'search'),
                prefixIcon: const Icon(Icons.search),
                filled: true,
                contentPadding: EdgeInsets.zero,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          SizedBox(
            height: 48,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(appText(ref, 'all')),
                    selected: _category == null,
                    onSelected: (_) => setState(() => _category = null),
                  ),
                ),
                for (final c in categories)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(c.name),
                      selected: _category == c.name,
                      onSelected: (_) => setState(() => _category = c.name),
                    ),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text('${list.length} ${appText(ref, 'latest')}'),
            ),
          ),
          Expanded(
            child: list.isEmpty
                ? Center(child: Text(appText(ref, 'all')))
                : GridView.builder(
                    padding: const EdgeInsets.fromLTRB(12, 4, 12, 16),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      childAspectRatio: 0.68,
                    ),
                    itemCount: list.length,
                    itemBuilder: (_, i) => ProductCard(product: list[i]),
                  ),
          ),
        ],
      ),
    );
  }
}
