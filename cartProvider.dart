import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'features/shoppingCart.dart';

class CartNotifier extends Notifier<Map<int, CartItem>> {
  @override
  Map<int, CartItem> build() {
    return {};
  }

  int getTotalItems() {
    return state.length;
  }

  double getTotalPrice() {
    double budget = 0;
    final a = state.values.toList();
    for (int i = 0; i < state.length; i++) {
      budget += a[i].product.price;
    }
    return budget;
  }

  void toggleCart(CartItem cart) {
    final carts = {...state};
    if (state.containsKey(cart.product.id)) {
      carts.remove(cart.product.id);
      print('Çalıştı');
    } else {
      carts[cart.product.id] = cart;
    }

    state = carts;
  }

  void increaseQuantity(CartItem cart) {
    final updatedCart = {...state};

    final currentItem = updatedCart[cart.product.id];

    if (currentItem != null) {
      updatedCart[cart.product.id] = CartItem(
        product: currentItem.product,
        quantity: currentItem.quantity + 1,
      );
    }

    state = updatedCart;
  }

  void decreaseQuantity(CartItem cart) {
    final updatedCart = {...state};

    final currentItem = updatedCart[cart.product.id];

    if (currentItem != null && currentItem.quantity != 1) {
      updatedCart[cart.product.id] = CartItem(
        product: currentItem.product,
        quantity: currentItem.quantity - 1,
      );
    }

    state = updatedCart;
  }
}

final cartProvider = NotifierProvider<CartNotifier, Map<int, CartItem>>(
  CartNotifier.new,
);
