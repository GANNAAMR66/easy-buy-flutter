import 'dart:convert';
import 'package:http/http.dart' as http;

import '../../../../core/constants/api_constants.dart';
import '../models/product_model.dart';

// The only file that talks to the internet
class ProductRemoteDataSource {
  final String? bearerToken;

  ProductRemoteDataSource({this.bearerToken});

  Future<List<String>> fetchCategories() async {
    var response = await http
        .get(Uri.parse(categoriesUrl))
        .timeout(Duration(seconds: 10));

    if (response.statusCode != 200) {
      throw Exception('Failed to load categories');
    }

    var data = jsonDecode(response.body);
    List<String> names = [];

    if (data is List) {
      for (var item in data) {
        String? name;

        if (item is String) {
          name = item;
        } else if (item is Map) {
          var value = item['name'] ?? item['slug'];
          if (value is String) {
            name = value;
          }
        }

        // the dropdown crashes if two items have the same value
        if (name != null && name.isNotEmpty && !names.contains(name)) {
          names.add(name);
        }
      }
    }

    return names;
  }

  Future<bool> postProduct(ProductModel product) async {
    Map<String, String> headers = {'Content-Type': 'application/json'};

    final token = bearerToken;
    if (token != null && token.isNotEmpty) {
      headers['Authorization'] = 'Bearer $token';
    }

    var response = await http
        .post(
          Uri.parse(createProductUrl),
          headers: headers,
          body: jsonEncode(product.toJson()),
        )
        .timeout(Duration(seconds: 10));

    return response.statusCode == 200 || response.statusCode == 201;
  }
}
