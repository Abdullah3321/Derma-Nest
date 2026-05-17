import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../config/api_config.dart';
import '../models/skin_analysis.dart';
import '../services/api_client.dart';

class AuthProvider extends ChangeNotifier {
  AppUser? _user;
  bool _isLoading = true;

  AppUser? get user => _user;
  bool get isAuthenticated => _user != null;
  bool get isLoading => _isLoading;

  static const _userKey = 'dermanest_user';
  static const _tokenKey = 'dermanest_token';

  AuthProvider() {
    _loadSession();
  }

  Future<void> _loadSession() async {
    final prefs = await SharedPreferences.getInstance();
    final storedUser = prefs.getString(_userKey);
    final storedToken = prefs.getString(_tokenKey);

    if (storedUser != null && storedToken != null) {
      ApiClient.setToken(storedToken);
      _user = AppUser.fromJson(jsonDecode(storedUser) as Map<String, dynamic>);

      try {
        final data = await ApiClient.getJson('${ApiConfig.authBase}/me');
        final userJson = data['user'] as Map<String, dynamic>;
        _user = AppUser(
          id: userJson['id'] as String,
          fullName: userJson['name'] as String,
          email: userJson['email'] as String,
        );
        await prefs.setString(_userKey, jsonEncode(_user!.toJson()));
      } catch (_) {
        await _clearSession(prefs);
        _user = null;
      }
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> login(String email, String password) async {
    final data = await ApiClient.postJson('${ApiConfig.authBase}/login', {
      'email': email.trim(),
      'password': password,
    });
    await _persistSession(data);
  }

  Future<void> register(String fullName, String email, String password) async {
    final data = await ApiClient.postJson('${ApiConfig.authBase}/signup', {
      'name': fullName.trim(),
      'email': email.trim(),
      'password': password,
    });
    await _persistSession(data);
  }

  Future<void> _persistSession(Map<String, dynamic> data) async {
    final token = data['token'] as String;
    final userJson = data['user'] as Map<String, dynamic>;
    final newUser = AppUser(
      id: userJson['id'] as String,
      fullName: userJson['name'] as String,
      email: userJson['email'] as String,
    );

    final prefs = await SharedPreferences.getInstance();
    ApiClient.setToken(token);
    await prefs.setString(_tokenKey, token);
    await prefs.setString(_userKey, jsonEncode(newUser.toJson()));

    _user = newUser;
    notifyListeners();
  }

  Future<void> _clearSession(SharedPreferences prefs) async {
    ApiClient.setToken(null);
    await prefs.remove(_userKey);
    await prefs.remove(_tokenKey);
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await _clearSession(prefs);
    _user = null;
    notifyListeners();
  }
}
