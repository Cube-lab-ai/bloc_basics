import 'package:flutter/widgets.dart';

abstract class Authstate {}

class AuthInitialState extends Authstate {}

class AuthLoadingState extends Authstate {}

class AuthSucessState extends Authstate {
  String message;
  AuthSucessState({required this.message});
}

class AuthFailureState extends Authstate {
  String message;
  AuthFailureState({required this.message});
}
