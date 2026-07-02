import '../../data/repositories/auth_repository_reg.dart';

class RegisterUsecase {
  final AuthRepositoryReg repository;

  RegisterUsecase(this.repository);

  Future<Map<String, dynamic>> call(
      String name,
      String mobileno,
      String email,
      String country,
      String password,
      String conpass
      ) {
    return repository.register(
      name, mobileno, email, country, password, conpass
    );
  }
}