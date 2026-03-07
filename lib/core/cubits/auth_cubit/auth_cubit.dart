import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_flutter_app/core/cubits/auth_cubit/auth_state.dart';
import 'package:my_flutter_app/core/models/user.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(NotAuthed());

  Dio dio = Dio();
  String? token;
  User? user;
  Future<void> login({required String email, required String password}) async {
    try {
      emit(Authtenticating());

      Response res = await dio.post(
        "https://wallets-workshop.dev-options.com/api/login",
        data: {"email": email, "password": password},
        options: Options(
          headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
          },
        ),
      );

      if (res.data["isSuccess"] == true) {
        token = res.data["data"]["token"];

        Map<String, dynamic> userInfo = res.data["data"]["user"];

        user = User.fromJson({...userInfo, "token": token});

        emit(Authenticated(authedUser: user!));
      } else {
        emit(AuthError());
      }
    } catch (e) {
      emit(AuthError());
    }
  }

  Future<void> register({
    required String name,
    required String email,
    required String mobile,
    required String password,
    required String passwordconfirmation,
  }) async {
    try {
      emit(Authtenticating());

      final response = await dio.post(
        "https://wallets-workshop.dev-options.com/api/register",
        data: {
          "name": name,
          "email": email,
          "mobile": mobile,
          "password": password,
          "password_confirmation": passwordconfirmation,
        },
      );

      if (response.data["isSuccess"] == true) {
        token = response.data["data"]["token"];

        Map<String, dynamic> userInfo = response.data["data"]["user"];

        user = User.fromJson({...userInfo, "token": token});

        emit(Authenticated(authedUser: user!));
      } else {
        emit(AuthError());
      }
    } catch (e) {
      emit(AuthError());
    }
  }

  void logout() {
    token = null;
    user = null;
    emit(NotAuthed());
  }
}
