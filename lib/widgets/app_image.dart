import 'dart:convert';
import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

const _wikiPages = <String, String>{
  'camry': 'Toyota Camry',
  'lexus': 'Lexus RX',
  'prius': 'Toyota Prius',
  'scoopy': 'Honda Scoopy',
  'nmax': 'Yamaha NMAX',
  'iphone': 'iPhone 15 Pro',
  'samsung': 'Samsung Galaxy S24',
  'macbook': 'MacBook Air',
  'gamingpc': 'Gaming computer',
  'land': 'Land lot',
  'house': 'Shophouse',
  'sofa': 'Couch',
  'bed': 'Bed',
  'nike': 'Nike Air Max',
  'job': 'Job fair',
  'poodle': 'Poodle',
  'aircon': 'Air conditioning',
};

const _headers = {'User-Agent': 'Khmer24StudentApp/1.0 (Flutter demo)'};

Future<Map<String, String>>? _photos; // loaded only once

Future<Map<String, String>> _loadPhotos() async {
  final client = HttpClient();
  try {
    final uri = Uri.https('en.wikipedia.org', '/w/api.php', {
      'action': 'query',
      'titles': _wikiPages.values.join('|'),
      'prop': 'pageimages',
      'pilimit': '50',
      'pithumbsize': '960',
      'redirects': '1',
      'format': 'json',
    });
    final request = await client.getUrl(uri);
    request.headers.set('User-Agent', _headers['User-Agent']!);
    final response = await request.close();
    final body = await response.transform(utf8.decoder).join();
    final query = jsonDecode(body)['query'] as Map<String, dynamic>;

    // Wikipedia may rename a title, so follow the new name
    final renamed = <String, String>{
      for (final r in [...?query['normalized'], ...?query['redirects']])
        r['from'] as String: r['to'] as String,
    };
    final images = <String, String>{
      for (final page in (query['pages'] as Map).values)
        if (page['thumbnail'] != null)
          page['title'] as String: page['thumbnail']['source'] as String,
    };

    final result = <String, String>{};
    _wikiPages.forEach((key, title) {
      var name = title;
      name = renamed[name] ?? name;
      name = renamed[name] ?? name;
      final link = images[name];
      if (link != null) result[key] = link;
    });
    return result;
  } catch (e) {
    debugPrint('Photo error: $e');
    return {};
  } finally {
    client.close();
  }
}

class AppImage extends StatelessWidget {
  final String url;
  final BoxFit fit;
  final double? width;
  final double? height;

  const AppImage({
    super.key,
    required this.url,
    this.fit = BoxFit.cover,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    if (!url.startsWith('icon:')) return _network(context, url);

    return FutureBuilder<Map<String, String>>(
      future: _photos ??= _loadPhotos(),
      builder: (context, snapshot) {
        final link = snapshot.data?[url.substring(5)];
        return link == null ? _box(context) : _network(context, link);
      },
    );
  }

  Widget _network(BuildContext context, String link) {
    return CachedNetworkImage(
      imageUrl: link,
      httpHeaders: _headers,
      fit: fit,
      width: width,
      height: height,
      placeholder: (_, _) => _box(context),
      errorWidget: (_, _, _) => _box(context),
    );
  }

  Widget _box(BuildContext context) => Container(
        width: width,
        height: height,
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        alignment: Alignment.center,
        child: const Icon(Icons.image_outlined),
      );
}