import '../../domain/entities/product.dart';

// A Product that also knows how to become JSON
class ProductModel extends Product {
  const ProductModel({
    required super.title,
    required super.category,
    required super.price,
    required super.stock,
    required super.description,
  });

  factory ProductModel.fromEntity(Product product) {
    return ProductModel(
      title: product.title,
      category: product.category,
      price: product.price,
      stock: product.stock,
      description: product.description,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'category': category,
      'price': price,
      'stock': stock,
      'description': description,
    };
  }
}
