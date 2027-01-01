import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'providers/theme_provider.dart';
import 'screens/splash_screen.dart';

class Khmer24App extends ConsumerWidget {
  const Khmer24App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dark = ref.watch(themeProvider);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Khmer24 Clone',
      themeMode: dark ? ThemeMode.dark : ThemeMode.light,
      theme: _theme(Brightness.light),
      darkTheme: _theme(Brightness.dark),
      home: const SplashScreen(),
    );
  }

  ThemeData _theme(Brightness brightness) {
    final scheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF0796C8),
      brightness: brightness,
    );
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: brightness == Brightness.dark ? const Color(0xFF08090B) : const Color(0xFFF5F6F8),
      cardTheme: CardThemeData(elevation: 0, color: brightness == Brightness.dark ? const Color(0xFF1B1C20) : Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
      colorScheme: scheme,
      appBarTheme: AppBarTheme(
        backgroundColor: brightness == Brightness.dark ? const Color(0xFF101114) : scheme.surface,
        foregroundColor: scheme.onSurface,
        centerTitle: false,
      ),
    );
  }
}
