import 'package:get_it/get_it.dart';
final sl = GetIt.instance;

Future<void> configureDependencies() async {

  // Blocs
  sl.registerFactory(() => AuthBloc());
  sl.registerFactory(() => LogoutBloc());

}