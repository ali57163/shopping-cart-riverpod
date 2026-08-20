import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:j_to_s/week_4/Riverpod/ShoppinCartRive/features/model.dart';

class ProductService {
  final http.Client _client;

  ProductService({http.Client? client}) : _client = client ?? http.Client();

  final Uri _productsUri = Uri.parse('https://dummyjson.com/products');

  Future<List<Product6>> getProducts() async {
    final response = await _client.get(_productsUri);

    if (response.statusCode != 200)
      throw Exception("ürünler alınamadı, hata: ${response.statusCode}");

    final decodeBody = jsonDecode(response.body) as Map<String, dynamic>;
    final productsJson = decodeBody['products'] as List<dynamic>;

    return productsJson
        .map((json) => Product6.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
