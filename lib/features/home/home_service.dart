import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/constants/api_constants.dart';

class Product {
  final String name;
  final String category;
  final String image;
  final double price;
  final double rating;
  bool isFavorite = false;

  Product({
    required this.name,
    required this.category,
    required this.image,
    required this.price,
    required this.rating,
  });


  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      name: json['name'] ?? '',
      category: json['category'] ?? '',
      image: json['imageUrl'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      rating: (json['rating'] ?? 0).toDouble(),
    );
  }
}

class HomeService {
  static const bool useDummyData = true;
  static final List<Product> customProducts = [];

  static void addCustomProduct(Product product) {
    customProducts.insert(0, product);
  }

  Future<List<Product>> getProducts() async {
    if (useDummyData) {
      return [
          ...customProducts,
          Product(name: 'Amber Claw Clip', category: 'Hair Accessories', image: 'assets/images/Amber Claw Clip.jpg', price: 14, rating: 4.8),
        Product(name: 'Sculpted Gold Hoops', category: 'Jewelry', image: 'assets/images/Sculpted Gold Hoops.jpg', price: 28, rating: 4.9),
        Product(name: 'Sienna Mini Clutch', category: 'Bags', image: 'assets/images/Sienna Mini Clutch.jpg', price: 54, rating: 4.7),
        Product(name: 'Botanical Glow Serum', category: 'Beauty', image: 'assets/images/Botanical Glow Serum.jpg', price: 32, rating: 4.9),
      ];
    }

    final response = await http.get(
      Uri.parse('${ApiConstants.baseUrl}/api/products'),
    );

    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);
      return data.map((item) => Product.fromJson(item)).toList();
    } else {
      throw Exception('Failed to load products');
    }
  }
}

