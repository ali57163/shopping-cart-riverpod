import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:j_to_s/week_4/Riverpod/ShoppinCartRive/features/model.dart';
import 'package:j_to_s/week_4/Riverpod/ShoppinCartRive/service.dart';

final productServiceProvider2 = Provider<ProductService>((ref) {
  return ProductService();
});

final productsProvider = FutureProvider<List<Product6>>((ref) async {
  final _productService = ref.watch(productServiceProvider2);

  return _productService.getProducts();
});
