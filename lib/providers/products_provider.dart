import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/product_data.dart';
import '../models/product.dart';

class ProductsNotifier extends Notifier<List<Product>> {
  @override
  List<Product> build() => List<Product>.of(mockProducts);

  int nextId() {
    var maxId = 0;
    for (final p in state) {
      if (p.id > maxId) maxId = p.id;
    }
    return maxId + 1;
  }

  void add(Product p) => state = [p, ...state];

  void remove(int id) => state = state.where((p) => p.id != id).toList();
}

final productsProvider = NotifierProvider<ProductsNotifier, List<Product>>(
  ProductsNotifier.new,
);
