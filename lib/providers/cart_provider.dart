import 'package:flutter_riverpod/flutter_riverpod.dart';

class CartNotifier extends Notifier<Set<int>> {
  @override
  Set<int> build() => {};

  void add(int id) => state = {...state, id};
  void remove(int id) => state = {...state}..remove(id);
  void clear() => state = {};
}

final cartProvider = NotifierProvider<CartNotifier, Set<int>>(CartNotifier.new);