import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:junonai/features/home/data/repositories/home_repository_impl.dart';
import 'package:junonai/features/home/domain/usecases/home_usecase.dart';
import 'package:junonai/features/home/presentation/bloc/home_bloc.dart';
import 'app/app.dart';
import 'app/app_initializer.dart';
import '../features/auth/presentation/bloc/auth_bloc.dart';
import '../features/auth/domain/usecases/login_usecase.dart';
import '../features/auth/domain/usecases/register_usecase.dart';
import '../features/home/domain/usecases/home_usecase.dart';
import '../features/auth/data/repositories/auth_repository_impl.dart';
import '../features/auth/data/repositories/auth_repository_reg.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppInitializer.init(
    environment: 'dev',
  );
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => AuthBloc(
            loginUseCase: LoginUseCase(AuthRepositoryImpl()),
            registerUsecase: RegisterUsecase(AuthRepositoryReg())
          ),
        ),
        BlocProvider(
          create: (_) => HomeApp(
            homeUsecase: HomeUsecase(HomeRepositoryImpl()))
        ),
      ],
      child: const MyApp(),
    ),
  );
}