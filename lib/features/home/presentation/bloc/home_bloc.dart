import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/home_usecase.dart';

abstract class HomeBloc {}

class HomeEvent extends HomeBloc {
  final String email;

  HomeEvent(this.email);
}

abstract class HomeState {}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeSuccess extends HomeState {
  final Map<String, dynamic> data;

  HomeSuccess(this.data);
}

class HomeFailure extends HomeState {
  final String message;
  HomeFailure(this.message);
}

class HomeApp extends Bloc<HomeEvent, HomeState> {
  final HomeUsecase homeUsecase;

  HomeApp({
    required this.homeUsecase,
  }) : super(HomeInitial()) {

    on<HomeEvent>((event, emit) async {
      emit(HomeLoading());
      try {
        final result = await homeUsecase(
          event.email,
        );

        if (result["success"] == true) {
          emit(HomeSuccess(result["data"]));
        } else {
          emit(HomeFailure(result["message"] ?? "Login failed"));
        }
      } catch (e) {
        emit(HomeFailure(e.toString()));
      }
    });
  }
}