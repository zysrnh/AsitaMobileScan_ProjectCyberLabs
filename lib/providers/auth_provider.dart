import 'dart:convert';

import 'package:cl_alco_ticketing_mobile/config/app_logger.dart';
import 'package:cl_alco_ticketing_mobile/services/network_service.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider extends ChangeNotifier {
  static const tokenName = 'auth_token';
  static const userName = 'user_name';

  String? token;
  String? userData;

  bool _isLoading = false;
  bool _isLoggedIn = false;
  bool _isInitialized = false;

  bool get isLoading => _isLoading;
  bool get isLoggedIn => _isLoggedIn;
  bool get isInitialized => _isInitialized;

  Future<void> checkAuthStatus() async {
    final startTime = DateTime.now();
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String? token = prefs.getString(tokenName);
    _isLoggedIn = token != null;
    if (_isLoggedIn) {
      userData = prefs.getString(userName);
      this.token = token;
    }

    // Ensure at least 2 seconds of Splash screen
    final elapsed = DateTime.now().difference(startTime);
    if (elapsed.inMilliseconds < 2000) {
      await Future.delayed(
        Duration(milliseconds: 2000 - elapsed.inMilliseconds),
      );
    }

    _isInitialized = true;
    notifyListeners();
  }

  Future<String?> login(String email, String password) async {
    if (_isLoading) return null;

    _isLoading = true;
    notifyListeners();

    final response = await NetworkService().post('/api/login', {
      'email': email,
      'password': password,
    }, {});

    AppLogger.debug('Response', response);

    _isLoading = false;
    notifyListeners();

    if (response.success) {
      var token = response.data!['data']['token'];
      var user = response.data!['data']['user'];

      SharedPreferences prefs = await SharedPreferences.getInstance();
      prefs.setString(tokenName, token);
      prefs.setString(userName, jsonEncode(user));

      _isLoggedIn = true;
      notifyListeners();

      return null;
    } else {
      return response.error;
    }
  }

  void logout() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.remove(tokenName);
    prefs.remove(userName);

    _isLoggedIn = false;
    notifyListeners();
  }
}
