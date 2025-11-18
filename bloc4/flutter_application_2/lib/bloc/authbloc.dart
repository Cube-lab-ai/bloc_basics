import 'dart:math';

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_2/bloc/authevent.dart';
import 'package:flutter_application_2/bloc/authstate.dart';

class Authbloc extends Bloc<Authevent, Authstate> {
  Authbloc() : super(AuthInitialState()) {
    on<AuthLoginRequested>((event, emit) {
      print('triggered');
      print(event.username);
      if (event.username.isEmpty && event.passowrd.isEmpty) {
        emit(AuthFailureState(message: 'Missing User Name or Password'));
      } else {
        if (event.username.length < 6 && event.passowrd.length < 6) {
          emit(
            AuthFailureState(
              message: 'UserName or Password must be aleast 6 character length',
            ),
          );
        } else {
          emit(
            AuthSucessState(
              message: 'Login SucessFull with User ${event.username}',
            ),
          );
        }
      }
    });
  }
}
