import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/product_data.dart';
import '../models/product.dart';
import '../providers/auth_provider.dart';
import '../providers/products_provider.dart';
import '../widgets/app_image.dart';

class PostAdScreen extends ConsumerStatefulWidget {
  const PostAdScreen({super.key});

  @override
  ConsumerState<PostAdScreen> createState() => _PostAdScreenState();
}

class _PostAdScreenState extends ConsumerState<PostAdScreen> {
  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _price = TextEditingController();
  final _desc = TextEditingController();
  late final TextEditingController _phone;
  String? _category;
  String? _location;
  String _condition = 'ប្រើហើយ';
  final List<String> _images = [];

  @override
  void initState() {
    super.initState();
    _phone = TextEditingController(text: ref.read(authProvider)?.phone ?? '');
  }

  @override
  void dispose() {
    _title.dispose();
    _price.dispose();
    _desc.dispose();
    _phone.dispose();
    super.dispose();
  }

  void _addImage() {
    if (_images.length >= 5) return;
    final seed = DateTime.now().microsecondsSinceEpoch;
    setState(() => _images.add('https://picsum.photos/seed/post$seed/700/700'));
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final notifier = ref.read(productsProvider.notifier);
    final user = ref.read(authProvider);
    final id = notifier.nextId();
    final imgs = _images.isEmpty
        ? <String>['https://picsum.photos/seed/default$id/700/700']
        : List<String>.of(_images);

    notifier.add(
      Product(
        id: id,
        title: _title.text.trim(),
        price: double.tryParse(_price.text.trim()) ?? 0,
        category: _category!,
        location: _location!,
        images: imgs,
        description: _desc.text.trim(),
        seller: user?.name ?? 'ខ្ញុំ',
        phone: _phone.text.trim(),
        condition: _condition,
        postedAt: DateTime.now(),
        views: 0,
        isOwn: true,
      ),
    );

    final messenger = ScaffoldMessenger.of(context);
    Navigator.of(context).pop();
    messenger.showSnackBar(
      const SnackBar(content: Text('ផ្សាយទំនិញបានជោគជ័យ!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    const gap = SizedBox(height: 14);

    return Scaffold(
      appBar: AppBar(title: const Text('ផ្សាយទំនិញ')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              'រូបភាព (${_images.length}/5)',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 90,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  InkWell(
                    onTap: _addImage,
                    child: Container(
                      width: 90,
                      margin: const EdgeInsets.only(right: 8),
                      decoration: BoxDecoration(
                        border: Border.all(color: scheme.outline),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.add_a_photo_outlined, size: 32),
                    ),
                  ),
                  for (var i = 0; i < _images.length; i++)
                    Stack(
                      children: [
                        Container(
                          width: 90,
                          height: 90,
                          margin: const EdgeInsets.only(right: 8),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: AppImage(url: _images[i]),
                          ),
                        ),
                        Positioned(
                          top: 2,
                          right: 10,
                          child: GestureDetector(
                            onTap: () => setState(() => _images.removeAt(i)),
                            child: const CircleAvatar(
                              radius: 11,
                              backgroundColor: Colors.black54,
                              child: Icon(Icons.close,
                                  size: 14, color: Colors.white),
                            ),
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(top: 4),
              child: Text(
                'ចុចរូបកាមេរ៉ាដើម្បីបន្ថែមរូបភាពគំរូ',
                style: TextStyle(fontSize: 11),
              ),
            ),
            gap,
            TextFormField(
              controller: _title,
              decoration: const InputDecoration(
                labelText: 'ចំណងជើង',
                border: OutlineInputBorder(),
              ),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'សូមបញ្ចូលចំណងជើង' : null,
            ),
            gap,
            DropdownButtonFormField<String>(
              initialValue: _category,
              decoration: const InputDecoration(
                labelText: 'ប្រភេទ',
                border: OutlineInputBorder(),
              ),
              items: [
                for (final c in categories)
                  DropdownMenuItem(value: c.name, child: Text(c.name)),
              ],
              onChanged: (v) => setState(() => _category = v),
              validator: (v) => v == null ? 'សូមជ្រើសរើសប្រភេទ' : null,
            ),
            gap,
            TextFormField(
              controller: _price,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: const InputDecoration(
                labelText: 'តម្លៃ (USD)',
                prefixText: '\$ ',
                border: OutlineInputBorder(),
              ),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'សូមបញ្ចូលតម្លៃ' : null,
            ),
            gap,
            DropdownButtonFormField<String>(
              initialValue: _location,
              decoration: const InputDecoration(
                labelText: 'ទីតាំង',
                border: OutlineInputBorder(),
              ),
              items: [
                for (final l in locations)
                  DropdownMenuItem(value: l, child: Text(l)),
              ],
              onChanged: (v) => setState(() => _location = v),
              validator: (v) => v == null ? 'សូមជ្រើសរើសទីតាំង' : null,
            ),
            gap,
            Text('ស្ថានភាព', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              children: [
                for (final c in const ['ថ្មី', 'ប្រើហើយ'])
                  ChoiceChip(
                    label: Text(c),
                    selected: _condition == c,
                    onSelected: (_) => setState(() => _condition = c),
                  ),
              ],
            ),
            gap,
            TextFormField(
              controller: _desc,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'ការពិពណ៌នា',
                alignLabelWithHint: true,
                border: OutlineInputBorder(),
              ),
              validator: (v) => (v == null || v.trim().length < 10)
                  ? 'ការពិពណ៌នាយ៉ាងតិច 10 តួអក្សរ'
                  : null,
            ),
            gap,
            TextFormField(
              controller: _phone,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'លេខទូរស័ព្ទ',
                prefixIcon: Icon(Icons.phone_outlined),
                border: OutlineInputBorder(),
              ),
              validator: (v) => (v == null || v.trim().length < 8)
                  ? 'លេខទូរស័ព្ទមិនត្រឹមត្រូវ'
                  : null,
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 50,
              child: FilledButton.icon(
                onPressed: _submit,
                icon: const Icon(Icons.check),
                label: const Text('ផ្សាយឥឡូវនេះ'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
