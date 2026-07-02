import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/register_usecase.dart';

abstract class AuthEvent {}

class LoginEvent extends AuthEvent {
  final String email;
  final String password;

  LoginEvent(this.email, this.password);
}

class RegisterEvent extends AuthEvent {
  final String name;
  final String mobileno;
  final String email;
  final String country;
  final String password;
  final String conpass;

  RegisterEvent(
      this.name,
      this.mobileno,
      this.email,
      this.country,
      this.password,
      this.conpass,
      );
}

abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthSuccess extends AuthState {}

class AuthFailure extends AuthState {
  final String message;
  AuthFailure(this.message);
}

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUseCase loginUseCase;
  final RegisterUsecase registerUsecase;

  AuthBloc({
    required this.loginUseCase,
    required this.registerUsecase,
  }) : super(AuthInitial()) {

    /// LOGIN
    on<LoginEvent>((event, emit) async {
      emit(AuthLoading());
      try {
        final result = await loginUseCase(
          event.email,
          event.password,
        );

        if (result["success"] == true) {
          emit(AuthSuccess());
        } else {
          emit(AuthFailure(result["message"] ?? "Login failed"));
        }
      } catch (e) {
        emit(AuthFailure(e.toString()));
      }
    });

    /// REGISTER
    on<RegisterEvent>((event, emit) async {
      emit(AuthLoading());
      try {
        final result = await registerUsecase(
          event.name,
          event.mobileno,
          event.email,
          event.country,
          event.password,
          event.conpass,
        );

        if (result["success"] == true) {
          emit(AuthSuccess());
        } else {
          emit(AuthFailure(result["message"] ?? "Register failed"));
        }
      } catch (e) {
        emit(AuthFailure(e.toString()));
      }
    });
  }
}