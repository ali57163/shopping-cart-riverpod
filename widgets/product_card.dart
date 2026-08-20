import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:j_to_s/week_4/Riverpod/ShoppinCartRive/cartProvider.dart';
import 'package:j_to_s/week_4/Riverpod/ShoppinCartRive/favorite_provider.dart';
import 'package:j_to_s/week_4/Riverpod/ShoppinCartRive/features/model.dart';
import 'package:j_to_s/week_4/Riverpod/ShoppinCartRive/features/shoppingCart.dart';

class ProductCard extends ConsumerWidget {
  final Product6 theProduct;

  const ProductCard({required this.theProduct, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isFavorite = ref.watch(
      favoriteProvider.select((favorites) => favorites.contains(theProduct.id)),
    );
    final carts = ref.watch(cartProvider);
    final inCarts = ref.watch(
      cartProvider.select((favorites) => carts.containsKey(theProduct.id)),
    );

    return Column(
      children: [
        Card(
          child: ListTile(
            leading: Image.network(
              theProduct.thumbnail,
              width: 60,
              fit: BoxFit.cover,
            ),

            title: Text(theProduct.title),
            subtitle: Text(
              theProduct.category + '  ' + '\$${theProduct.price}',
            ),
            trailing: IconButton(
              onPressed: () {
                ref
                    .read(favoriteProvider.notifier)
                    .toggleFavorite(theProduct.id);
              },

              icon: Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,

                color: isFavorite ? Colors.red : Colors.grey,
              ),
            ),
          ),
        ),

        IconButton(
          onPressed: () {
            ref
                .read(cartProvider.notifier)
                .toggleCart(CartItem(product: theProduct, quantity: 1));
          },

          icon: Icon(
            inCarts ? Icons.add_shopping_cart : Icons.shopping_bag,

            color: inCarts ? Colors.red : Colors.grey,
          ),
        ),
      ],
    );
  }
}
