import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AuthRepository {
  AuthRepository({http.Client? client}) 
    : _client = client ?? http.Client();

  static const _baseUri = 'https://it-flutter.wdscode.guru/wp-json/flutter/v1';
  static const _tokenKey = 'auth_token';

  final http.Client _client;
  SharedPreferences? _prefs;
  bool? _cachedAuthStatus;
  DateTime? _authStatusCacheTime;

  Future<SharedPreferences> get _sharedPreferences async {
    _prefs ??= await SharedPreferences.getInstance();
    return _prefs!;
  }

  /// Pre-initialize SharedPreferences to prevent blocking later
  Future<void> initialize() async {
    try {
      _prefs ??= await SharedPreferences.getInstance();
    } catch (e) {
      print('Error initializing SharedPreferences: $e');
    }
  }

  Future<void> login({required String email, required String password}) async {
    print('logging in');
    final response = await _client.post(
      Uri.parse('$_baseUri/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'username': email, 'password': password}),
    );
    print(response.body);
    if (response.statusCode != 200) {
      throw AuthException(
        message: _parseError(response.body) ?? 'Не удалось войти.',
      );
    }
    
    // Сохраняем токен
    final token = _parseToken(response.body);
    if (token != null) {
      await _saveToken(token);
      _cachedAuthStatus = true;
      _authStatusCacheTime = DateTime.now();
    }
  }

  Future<void> signUp({
    required String username,
    required String email,
    required String password,
  }) async {
    final response = await _client.post(
      Uri.parse('$_baseUri/register'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'username': email, 'password': password, 'name':'username',}),
    );
    print(response.body);
    if (response.statusCode != 200) {
      throw AuthException(
        message: _parseError(response.body) ?? 'Не удалось зарегистрироваться.',
      );
    }
    
    // Сохраняем токен
    final token = _parseToken(response.body);
    if (token != null) {
      await _saveToken(token);
      _cachedAuthStatus = true;
      _authStatusCacheTime = DateTime.now();
    }
  }

  Future<String?> getToken() async {
    try {
      final prefs = await _sharedPreferences;
      return prefs.getString(_tokenKey);
    } catch (e) {
      print('Error getting token: $e');
      return null;
    }
  }

  Future<bool> isAuthenticated() async {
    // Cache auth status for 1 second to prevent excessive checks
    final now = DateTime.now();
    if (_cachedAuthStatus != null && 
        _authStatusCacheTime != null && 
        now.difference(_authStatusCacheTime!).inSeconds < 1) {
      return _cachedAuthStatus!;
    }

    try {
      final token = await getToken();
      final isAuth = token != null && token.isNotEmpty;
      _cachedAuthStatus = isAuth;
      _authStatusCacheTime = now;
      return isAuth;
    } catch (e) {
      print('Error checking authentication: $e');
      // Return false on error to prevent infinite loops
      _cachedAuthStatus = false;
      _authStatusCacheTime = now;
      return false;
    }
  }

  Future<void> logout() async {
    try {
      final prefs = await _sharedPreferences;
      await prefs.remove(_tokenKey);
      _cachedAuthStatus = false;
      _authStatusCacheTime = DateTime.now();
    } catch (e) {
      print('Error during logout: $e');
      // Clear cache even if prefs operation fails
      _cachedAuthStatus = false;
      _authStatusCacheTime = DateTime.now();
    }
  }

  Future<void> _saveToken(String token) async {
    try {
      final prefs = await _sharedPreferences;
      await prefs.setString(_tokenKey, token);
      _cachedAuthStatus = true;
      _authStatusCacheTime = DateTime.now();
    } catch (e) {
      print('Error saving token: $e');
      rethrow;
    }
  }

  String? _parseToken(String body) {
    try {
      final decoded = jsonDecode(body) as Map<String, dynamic>;
      // Согласно API: data.token
      if (decoded['data'] != null && decoded['data'] is Map) {
        final data = decoded['data'] as Map<String, dynamic>;
        return data['token'] as String?;
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  String? _parseError(String body) {
    try {
      final decoded = jsonDecode(body) as Map<String, dynamic>;
      return decoded['error'] as String?;
    } catch (_) {
      return null;
    }
  }
}

class AuthException implements Exception {
  AuthException({required this.message});

  final String message;

  @override
  String toString() => message;
}
