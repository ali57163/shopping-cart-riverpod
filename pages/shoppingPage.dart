import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:j_to_s/week_4/Riverpod/ShoppinCartRive/provider.dart';
import 'package:j_to_s/week_4/Riverpod/ShoppinCartRive/widgets/product_card.dart';

class ShoppingPage extends ConsumerWidget {
  ShoppingPage() : super();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final _products = ref.watch(productsProvider);
    
    return _products.when(
      data: (products) {
        return Scaffold(
          appBar: AppBar(
            title: Text('Shopping Cart'),
            actions: [
              IconButton(
                onPressed: () {
                  context.go("/cart");
                },
                icon: Icon(Icons.shopping_cart),
              ),

              IconButton(
                onPressed: () {
                  context.go("/favorite");
                },
                icon: Icon(Icons.favorite),
              ),
            ],
          ),
          body: ListView.builder(
            itemCount: products.length,
            itemBuilder: (context, i) {
              final nowProduct = products[i];

              return ProductCard(theProduct: nowProduct);
            },
          ),
        );
      },
      error: (error, trace) {
        return Center(child: Text('hata verdi = $error'));
      },
      loading: () {
        return const Center(child: CircularProgressIndicator());
      },
    );

    throw UnimplementedError();
  }
}
