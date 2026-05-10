import 'package:flutter/material.dart';

class AuthProvider with ChangeNotifier {
  bool _isLoggedIn = false;
  bool get isLoggedIn => _isLoggedIn;

  Future<bool> login(String username, String password) async {
    await Future.delayed(const Duration(milliseconds: 500));
    _isLoggedIn = true;
    notifyListeners();
    return true;
  }
}
