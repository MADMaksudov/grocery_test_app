import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../auth/data/auth_repository.dart';
import '../models/category.dart';
import '../models/home_data.dart';
import '../models/product.dart';

class HomeRepository {
  HomeRepository({
    http.Client? client,
    AuthRepository? authRepository,
  })  : _client = client ?? http.Client(),
        _authRepository = authRepository ?? AuthRepository();

  static const _baseUri = 'https://it-flutter.wdscode.guru/wp-json/flutter/v1';

  final http.Client _client;
  final AuthRepository _authRepository;

  Future<HomeData> getHomeData() async {
    try {
      print('started');
      final token = await _authRepository.getToken()
          .timeout(const Duration(seconds: 3), onTimeout: () {
        print('Token retrieval timeout');
        return null;
      });
      
      final headers = {
        'Content-Type': 'application/json',
        if (token != null) 'Authorization': 'Bearer $token',
      };

      final response = await _client
          .get(
            Uri.parse('$_baseUri/home'),
            headers: headers,
          )
          .timeout(
            const Duration(seconds: 10),
            onTimeout: () {
              throw Exception('Request timeout: Failed to load home data');
            },
          );
      
      print('Response status: ${response.statusCode}');
      
      if (response.statusCode == 200) {
        try {
          final decoded = jsonDecode(response.body) as Map<String, dynamic>;
          
          if (decoded['status'] == true && decoded['data'] != null) {
            final homeDataJson = decoded['data'] as Map<String, dynamic>;
            return HomeData.fromJson(homeDataJson);
          }
          throw Exception('Invalid response format: Failed to load home data');
        } catch (e) {
          print('JSON parsing error: $e');
          final bodyPreview = response.body.length > 500 
              ? response.body.substring(0, 500) 
              : response.body;
          print('Response body preview: $bodyPreview');
          throw Exception('Failed to parse home data: $e');
        }
      } else {
        throw Exception('Failed to load home data: ${response.statusCode}');
      }
    } catch (e) {
      print('Error in getHomeData: $e');
      rethrow;
    }
  }

  Future<List<Category>> getCategories() async {
    final token = await _authRepository.getToken();
    final headers = {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };

    final response = await _client.get(
      Uri.parse('$_baseUri/product/categories'),
      headers: headers,
    );

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body) as Map<String, dynamic>;
      if (decoded['status'] == true && decoded['data'] != null) {
        final data = decoded['data'] as List;
        return data
            .map((item) => Category.fromJson(item as Map<String, dynamic>))
            .toList();
      }
      return [];
    } else {
      throw Exception('Failed to load categories: ${response.statusCode}');
    }
  }

  Future<Product> getProductDetail(int productId) async {
    final token = await _authRepository.getToken();
    final headers = {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };

    final response = await _client.get(
      Uri.parse('$_baseUri/product?id=$productId'),
      headers: headers,
    );

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body) as Map<String, dynamic>;
      if (decoded['status'] == true && decoded['data'] != null) {
        return Product.fromJson(decoded['data'] as Map<String, dynamic>);
      }
      throw Exception('Failed to load product detail');
    } else {
      throw Exception('Failed to load product detail: ${response.statusCode}');
    }
  }

  Future<List<Product>> getProducts({String? tag}) async {
    final token = await _authRepository.getToken();
    final headers = {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };

    final uri = tag != null
        ? Uri.parse('$_baseUri/products?tag=$tag')
        : Uri.parse('$_baseUri/products');

    final response = await _client.get(uri, headers: headers);

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body) as Map<String, dynamic>;
      if (decoded['status'] == true && decoded['data'] != null) {
        final data = decoded['data'] as Map<String, dynamic>;
        final products = data['products'] as List?;
        if (products != null) {
          return products
              .map((item) => Product.fromJson(item as Map<String, dynamic>))
              .toList();
        }
      }
      return [];
    } else {
      throw Exception('Failed to load products: ${response.statusCode}');
    }
  }
}

