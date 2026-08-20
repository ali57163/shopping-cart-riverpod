import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:j_to_s/week_4/Riverpod/ShoppinCartRive/cartProvider.dart';
import 'package:j_to_s/week_4/Riverpod/ShoppinCartRive/features/shoppingCart.dart';

class Cartpage extends ConsumerWidget {
  Cartpage({super.key});

  void _increaseQuant(WidgetRef ref, CartItem cart) {
    ref.read(cartProvider.notifier).increaseQuantity(cart);
  }

  void _decreaseQuant(WidgetRef ref, CartItem cart) {
    ref.read(cartProvider.notifier).decreaseQuantity(cart);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final _cartProducts = ref.watch(cartProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text('Shopping Cart'),
        actions: [
          IconButton(
            onPressed: () {
              context.go('/');
            },
            icon: Icon(Icons.home),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: _cartProducts.length,
        itemBuilder: (c, i) {
          List cartItems = _cartProducts.values.toList();
          CartItem now = cartItems[i];

          return cartCard(now, ref);
        },
      ),
    );
  }

  Widget cartCard(CartItem theItem, WidgetRef ref) {
    return Column(
      children: [
        Card(
          child: ListTile(
            leading: Image.network(
              theItem.product.thumbnail,
              width: 60,
              fit: BoxFit.cover,
            ),

            title: Text(theItem.product.title),
            subtitle: Text(
              theItem.product.category + '  ' + '\$${theItem.product.price}',
            ),
          ),
        ),
        SizedBox(height: 5),
        Row(
          children: [
            IconButton(
              onPressed: () => _decreaseQuant(ref, theItem),
              icon: Icon(Icons.remove),
            ),
            Container(
              height: 25,
              width: 25,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.black38,
              ),
              child: Center(child: Text(theItem.quantity.toString())),
            ),
            IconButton(
              onPressed: () => _increaseQuant(ref, theItem),
              icon: Icon(Icons.add),
            ),
          ],
        ),
      ],
    );
  }
}
