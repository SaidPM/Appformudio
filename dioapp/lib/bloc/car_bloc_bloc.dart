import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';

part 'car_bloc_event.dart';
part 'car_bloc_state.dart';

class CarBlocBloc extends Bloc<CarBlocEvent, CarBlocState> {
  CarBlocBloc() : super(LoadInitial()) {
    on<Cargardata>((event, emit) async {
      emit(LoadLoading());

      final dio = Dio();
      final url = "https://mocki.io/v1/fb361419-5a2a-46e9-a2be-8f766ca230d6";

      try{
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
