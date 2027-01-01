import 'package:flutter_riverpod/flutter_riverpod.dart';

class LanguageNotifier extends Notifier<String> {
  @override
  String build() => 'km';
  void setLanguage(String code) => state = code;
}
final languageProvider = NotifierProvider<LanguageNotifier, String>(LanguageNotifier.new);
