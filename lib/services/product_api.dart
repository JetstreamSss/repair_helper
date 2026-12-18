import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/product.dart';

class ProductApi {
  Future<List<Product>> fetch() async {
    final response = await http
        .get(
          Uri.parse(
            'https://dummyjson.com/products/category/smartphones?limit=30',
          ),
        )
        .timeout(const Duration(seconds: 12));
    if (response.statusCode != 200)
      throw Exception('Сервер временно недоступен');
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    return (data['products'] as List)
        .map((item) => Product.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
