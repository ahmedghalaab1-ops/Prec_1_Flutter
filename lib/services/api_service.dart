// services/api_service.dart
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/product.dart';
import '../models/user.dart';
import '../utils/constants.dart';

class ApiService {
  // Get Products
  Future<List<Product>> getProducts() async {
    final response = await http.get(
      Uri.parse('${Constants.productsBaseUrl}/products'),
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);

      return data
          .map((json) => Product.fromJson(json))
          .toList();
    } else {
      throw Exception('Failed to load products');
    }
  }

  // Register User
  Future<bool> register(User user) async {
    final response = await http.post(
      Uri.parse('${Constants.authBaseUrl}/User/Registration'),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode(user.toJson()),
    );

    return response.statusCode == 200 ||
        response.statusCode == 201;
  }

  // Login User
  Future<bool> login(String userName, String password) async {
    final response = await http.post(
      Uri.parse('${Constants.authBaseUrl}/User/Login'),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'userName': userName,
        'password': password,
      }),
    );

    return response.statusCode == 200;
  }
}