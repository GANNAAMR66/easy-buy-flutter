import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'features/add_product/data/datasources/product_remote_data_source.dart';
import 'features/add_product/data/repositories/product_repository_impl.dart';
import 'features/add_product/domain/usecases/add_product.dart';
import 'features/add_product/domain/usecases/get_categories.dart';
import 'features/add_product/domain/usecases/validate_product.dart';
import 'features/add_product/presentation/screens/add_product_screen.dart';

Widget buildAddProductScreen() {
  final remoteDataSource = ProductRemoteDataSourceImpl(client: http.Client());
  final repository = ProductRepositoryImpl(remoteDataSource: remoteDataSource);

  return AddProductScreen(
    getCategories: GetCategories(repository),
    addProduct: AddProduct(repository),
    validateProduct: ValidateProduct(),
  );
}
