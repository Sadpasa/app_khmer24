import 'package:flutter/material.dart';

String formatPrice(double price) {
  final s = price.toStringAsFixed(0);
  final buf = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) buf.write(',');
    buf.write(s[i]);
  }
  return '\$$buf';
}

String timeAgo(DateTime t) {
  final d = DateTime.now().difference(t);
  if (d.inMinutes < 1) return 'អម្បាញ់មិញ';
  if (d.inMinutes < 60) return '${d.inMinutes} នាទីមុន';
  if (d.inHours < 24) return '${d.inHours} ម៉ោងមុន';
  return '${d.inDays} ថ្ងៃមុន';
}

Color priceColor(BuildContext context) =>
    Theme.of(context).brightness == Brightness.dark
        ? Colors.orangeAccent
        : Colors.deepOrange;
