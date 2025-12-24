import 'package:flutter_riverpod/legacy.dart';
import '../model/product_model.dart';

class WishlistNotifier extends StateNotifier<List<Product>> {
  WishlistNotifier() : super([]);

  void toggle(Product product) {
    if (state.contains(product)) {
      state = state.where((p) => p != product).toList();
    } else {
      state = [...state, product];
    }
  }
}

final wishlistProvider =
StateNotifierProvider<WishlistNotifier, List<Product>>(
        (ref) => WishlistNotifier());
