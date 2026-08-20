import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:j_to_s/week_4/Riverpod/ShoppinCartRive/favorite_provider.dart';
import 'package:j_to_s/week_4/Riverpod/ShoppinCartRive/provider.dart';

import '../features/model.dart';

class Favoritespage extends ConsumerWidget {
  Favoritespage() : super();

  List _favoriList = [];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final _products = ref.watch(productsProvider);
    final _favorites = ref.watch(favoriteProvider);

    for (var eleman in _products.value!) {
      if (_favorites.contains(eleman.id)) {
        _favoriList.add(eleman);
      }
    }

    return _products.when(
      data: (products) {
        return Scaffold(
          appBar: AppBar(
            title: Text('Favorites'),
            actions: [
              IconButton(
                onPressed: () {
                  context.go("/");
                },
                icon: Icon(Icons.home),
              ),
            ],
          ),
          body: ListView.builder(
            itemCount: _favoriList.length,
            itemBuilder: (context, i) {
              final nowProduct = _favoriList[i];

              return favoriteCard(nowProduct);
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
  }

  Widget favoriteCard(Product6 theProduct) {
    return Card(
      child: ListTile(
        leading: Image.network(
          theProduct.thumbnail,
          width: 60,
          fit: BoxFit.cover,
        ),

        title: Text(theProduct.title),
        subtitle: Text(theProduct.category + '  ' + '\$${theProduct.price}'),
      ),
    );
  }
}
