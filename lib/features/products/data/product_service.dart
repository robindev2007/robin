import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:robin/data/network/dio_client.dart';
import 'package:robin/features/products/data/products_model.dart';

final productServiceProvider = Provider((ref) {
  final dio = ref.watch(dioProvider);
  return ProductService(dio);
});

class ProductService {
  final Dio _dio;
  ProductService(this._dio);

  Future<List<Product>> fetchProducts() async {
    final response = await _dio.get('/products');
    return (response.data as List)
        .map((json) => Product.fromJson(json))
        .toList();
  }

  Future<Product> fetchProductDetails(int productId) async {
    final response = await _dio.get('/products/$productId');
    return Product.fromJson(response.data);
  }
}
