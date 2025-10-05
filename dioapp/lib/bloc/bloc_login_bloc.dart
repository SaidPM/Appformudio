import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';

part 'bloc_login_event.dart';
part 'bloc_login_state.dart';

class BlocLoginBloc extends Bloc<BlocLoginEvent, BlocLoginState> {
  BlocLoginBloc() : super(HomeInitial()) {
    on<IniciarSesion>((event, emit) async {
      emit(HomeLoading());
      
      final dio = Dio();
      final url = "https://jsonplaceholder.typicode.com/posts";

      try{
        final response = await dio.post(
          url,
         data: {
          "correo": event.correo,
          "contraseña": event.contrasena,
        });

        if (response.statusCode == 201) {
          emit(HomeSuccess());
        } else {
          emit(HomeFailure());
        }
      } catch (e) {
        emit(HomeFailure());
      }
    });
  }
}
