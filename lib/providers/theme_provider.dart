import 'package:flutter_riverpod/flutter_riverpod.dart';

class ThemeNotifier extends Notifier<bool> {
  @override
  bool build() => true; // false = light, true = dark

  void toggle() => state = !state;
  void setDark(bool value) => state = value;
}

final themeProvider = NotifierProvider<ThemeNotifier, bool>(ThemeNotifier.new);
