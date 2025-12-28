import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:robin/features/products/data/product_service.dart';
import 'package:robin/features/products/data/products_model.dart';

final productsProvider = FutureProvider<List<Product>>((ref) async {
  final service = ref.watch(productServiceProvider);

  return service.fetchProducts();
});

final productDetailsProvider = FutureProvider.family<Product, int>((
  ref,
  productId,
) async {
  final service = ref.watch(productServiceProvider);

  return service.fetchProductDetails(productId);
});
