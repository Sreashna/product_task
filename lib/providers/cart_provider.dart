import 'package:flutter_riverpod/legacy.dart';
import '../model/product_model.dart';

class CartNotifier extends StateNotifier<Map<Product, int>> {
  CartNotifier() : super({});

  void add(Product product) {
    state = {
      ...state,
      product: (state[product] ?? 0) + 1,
    };
  }

  void remove(Product product) {
    final newState = {...state};
    newState.remove(product);
    state = newState;
  }

  void increase(Product product) => add(product);

  void decrease(Product product) {
    if (state[product] == 1) {
      remove(product);
    } else {
      state = {
        ...state,
        product: state[product]! - 1,
      };
    }
  }

  double get totalPrice {
    double total = 0;
    state.forEach((product, qty) {
      total += product.price * qty;
    });
    return total;
  }
}

final cartProvider =
StateNotifierProvider<CartNotifier, Map<Product, int>>(
        (ref) => CartNotifier());
