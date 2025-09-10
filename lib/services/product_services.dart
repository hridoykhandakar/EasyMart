import 'dart:convert';

import "package:http/http.dart" as http;

import 'package:easy_mart/models/product_model.dart';

class ProductServices {
  static const String baseUrl = 'https://dummyjson.com';
  Future<List<Product>> fetchProducts() async {
    try {
      final response = await http.get(Uri.parse("$baseUrl/productsx"));
      print(response.statusCode);
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final List products = data["products"];
        return products.map((product) => Product.fromJson(product)).toList();
      }
    } catch (e) {
      throw Exception("Error $e");
    }
    throw Exception("Failed to fetch products");
  }
}
