import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';

part 'car_bloc_event.dart';
part 'car_bloc_state.dart';

class CarBlocBloc extends Bloc<CarBlocEvent, CarBlocState> {
  CarBlocBloc() : super(LoadInitial()) {
    on<Cargardata>((event, emit) async {
      emit(LoadLoading());
      await Future.delayed(const Duration(seconds: 2));

      final dio = Dio();
      final url = "https://mocki.io/v1/7b4a864e-0a6f-4c9a-a646-7070578661b9";

      try {
        final response = await dio.get(url);

        if (response.statusCode == 200) {
          emit(LoadSuccess(response.data));
        } else {
          emit(LoadFailure());
        }
      } catch (e) {
        emit(LoadFailure());
      }
    });
  }
}
