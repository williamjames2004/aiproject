import '../../data/repositories/home_repository_impl.dart';
class HomeUsecase {
  final HomeRepositoryImpl repository;
  HomeUsecase(this.repository);
  Future<Map<String, dynamic>> call(String email) {
    return repository.fetchData(email);
  }
}