import '../../data/repositories/auth_repository_impl.dart';

class LoginUseCase {
  final AuthRepositoryImpl repository;

  LoginUseCase(this.repository);

  Future<Map<String, dynamic>> call(String email, String password) {
    return repository.login(email, password);
  }
}