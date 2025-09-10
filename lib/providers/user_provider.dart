import 'package:easy_mart/models/user_model.dart';
import 'package:easy_mart/services/api_services.dart';
import 'package:flutter/foundation.dart';

class UserProvider extends ChangeNotifier {
  final ApiServices _apiServices = ApiServices();
  List<User> _users = [];
  List<User> get users => _users;
  bool _isLoading = false;
  bool get isLoafing => _isLoading;
  String? _error;
  String? get error => _error;

  Future<void> fetchUsers() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      _users = await _apiServices.fetchUsers();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
