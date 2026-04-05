import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/di/locator.dart';
import '../../domain/entities/product.dart';
import '../../domain/usecases/get_products_usecase.dart';

class ProductNotifier extends AsyncNotifier<List<Product>> {
  late final GetProductsUseCase _getProductsUseCase;

  @override
  Future<List<Product>> build() async {
    _getProductsUseCase = locator<GetProductsUseCase>();
    return _fetchProducts();
  }

  Future<List<Product>> _fetchProducts() async {
    final result = await _getProductsUseCase.execute();
    return result.fold(
      (error) => throw Exception(error), 
      (products) => products,
    );
  }

  // Fungsi untuk refresh data
  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _fetchProducts());
  }
}

final productProvider = AsyncNotifierProvider<ProductNotifier, List<Product>>(() {
  return ProductNotifier();
});