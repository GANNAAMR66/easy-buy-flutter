import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/product_remote_data_source.dart';
import '../models/product_model.dart';

const List<String> fallbackCategories = [
  'Hair Accessories',
  'Electronics',
  'Clothing',
  'Home',
];

// Keeps the promise made by ProductRepository, and handles errors
class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remoteDataSource;

  ProductRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<String>> getCategories() async {
    try {
      List<String> names = await remoteDataSource.fetchCategories();
      if (names.isEmpty) {
        return fallbackCategories;
      }
      return names;
    } catch (e) {
      return fallbackCategories;
    }
  }

  @override
  Future<bool> addProduct(Product product) async {
    try {
      return await remoteDataSource.postProduct(
        ProductModel.fromEntity(product),
      );
    } catch (e) {
      return false;
    }
  }
}
