import 'package:dartz/dartz.dart';
import '../repositories/auth_repository.dart';

class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase(this.repository);

  Future<Either<String, void>> execute(String email, String password) {
    return repository.login(email, password);
  }
}