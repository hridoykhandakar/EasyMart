import 'package:easy_mart/models/product_model.dart';
import 'package:easy_mart/services/product_services.dart';
import 'package:flutter/foundation.dart';

class ProductProvider with ChangeNotifier {
  List<Product> _products = [];
  bool _isLoading = false;
  String _error = '';

  List<Product> get products => _products;
  bool get isLoading => _isLoading;
  String get error => _error;
  final ProductServices _productServices = ProductServices();

  Future<void> fetchProducts() async {
    _isLoading = true;
    _error = "";
    notifyListeners();
    try {
      _products = await _productServices.fetchProducts();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
