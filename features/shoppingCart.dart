import 'package:j_to_s/week_4/Riverpod/ShoppinCartRive/features/model.dart';

class CartItem {
  final Product6 product;
  final int quantity;

  CartItem({required this.product, required this.quantity});

  CartItem copyWith({Product6? product, int? quantity}) {
    return CartItem(
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
    );
  }
}
