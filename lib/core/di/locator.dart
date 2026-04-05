import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
// Import untuk Product
import '../../features/product/data/repositories/product_repository_impl.dart';
import '../../features/product/domain/repositories/product_repository.dart';
import '../../features/product/domain/usecases/get_products_usecase.dart';

// Tambahkan Import untuk Auth di sini:
import '../../features/auth/data/domain/repositories/auth_repository.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/data/domain/usecases/login_usecase.dart';

// ... kode locator.dart selanjutnya

final locator = GetIt.instance;

Future<void> setupLocator() async {
  // 1. Core / External
  locator.registerLazySingleton(() => Supabase.instance.client);

  // 2. Repositories
  locator.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(locator()),
  );

  // 3. Use Cases
  locator.registerLazySingleton(() => GetProductsUseCase(locator()));

  locator.registerLazySingleton<AuthRepository>(
  () => AuthRepositoryImpl(locator()),
);

locator.registerLazySingleton(() => LoginUseCase(locator()));
}