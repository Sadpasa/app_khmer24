import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/language_provider.dart';
import '../providers/theme_provider.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dark = ref.watch(themeProvider);
    final lang = ref.watch(languageProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          Card(
            child: SwitchListTile(
              secondary: Icon(dark ? Icons.dark_mode : Icons.light_mode),
              title: const Text('Dark mode'),
              value: dark,
              onChanged: (v) => ref.read(themeProvider.notifier).setDark(v),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.language),
              title: const Text('Language'),
              trailing: DropdownButton<String>(
                value: lang,
                underline: const SizedBox(),
                items: const [
                  DropdownMenuItem(value: 'km', child: Text('ខ្មែរ')),
                  DropdownMenuItem(value: 'en', child: Text('English')),
                  DropdownMenuItem(value: 'zh', child: Text('中文')),
                  DropdownMenuItem(value: 'ko', child: Text('한국어')),
                ],
                onChanged: (v) {
                  if (v != null) {
                    ref.read(languageProvider.notifier).setLanguage(v);
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}