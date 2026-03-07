import 'package:my_flutter_app/core/models/user.dart';

abstract class AuthState {}

class NotAuthed extends AuthState {}

class Authenticated extends AuthState {
  User authedUser;
  Authenticated({required this.authedUser});
}

class Authtenticating extends AuthState {}

class AuthError extends AuthState {}
