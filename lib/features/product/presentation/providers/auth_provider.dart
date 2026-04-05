import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/di/locator.dart';
import '../../domain/usecases/login_usecase.dart';

class AuthNotifier extends StateNotifier<AsyncValue<void>> {
  AuthNotifier() : super(const AsyncData(null));

  Future<bool> login(String email, String password) async {
    state = const AsyncLoading();
    final loginUseCase = locator<LoginUseCase>();
    
    final result = await loginUseCase.execute(email, password);
    
    return result.fold(
      (error) {
        state = AsyncError(error, StackTrace.current);
        return false; // Gagal login
      },
      (_) {
        state = const AsyncData(null);
        return true; // Berhasil login
      },
    );
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AsyncValue<void>>((ref) {
  return AuthNotifier();
});