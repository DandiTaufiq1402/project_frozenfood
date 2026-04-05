import 'package:dartz/dartz.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../domain/domain/entities/product.dart';
import '../../domain/domain/repositories/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  final SupabaseClient supabase;

  ProductRepositoryImpl(this.supabase);

  @override
  Future<Either<String, List<Product>>> getProducts() async {
    try {
      final response = await supabase.from('products').select();
      
      // Mapping dari JSON (Model) ke Entity
      final products = (response as List).map((json) => Product(
        id: json['id'],
        name: json['name'],
        price: (json['price'] as num).toDouble(),
        stock: json['stock'],
      )).toList();

      return Right(products);
    } catch (e) {
      return Left('Gagal mengambil data produk: ${e.toString()}');
    }
  }

  @override
  Future<Either<String, void>> addProduct(Product product) async {
    // Implementasi insert ke supabase
    throw UnimplementedError();
  }
}