import '../entities/product.dart';

// A contract: it says WHAT can be done, not HOW
abstract class ProductRepository {
  Future<List<String>> getCategories();
  Future<bool> addProduct(Product product);
}
