import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:meta/meta.dart';

part 'cubitlogin_state.dart';

class CubitloginCubit extends Cubit<CubitloginState> {
  CubitloginCubit() : super(CubitloginInitial());

  Future<void> iniciarSesion(String correo, String contrasena) async {
    emit(CubitloginLoading());
    final dio = Dio();
    final url = "https://jsonplaceholder.typicode.com/posts";

    try {
      final response = await dio.post(
        url,
        data: {"correo": correo, "contraseña": contrasena},
      );

      if (response.statusCode == 201) {
        emit(CubitloginSuccess());
      } else {
        emit(CubitloginFailure());
      }
    } catch (e) {
      emit(CubitloginFailure());
    }
  }
}
