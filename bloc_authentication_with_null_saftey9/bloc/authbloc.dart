import 'package:flutter/widgets.dart';
import 'package:flutter_application_2/bloc/authevent.dart';
import 'package:flutter_application_2/bloc/authstate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Authbloc extends Bloc<Authevent, Authstate> {
  Authbloc() : super(AuthInitial()) {
    on<AuthLogInRequested>((event, emit) {
      // event.username is a nullable string (String?).
      // The ?. means:
      // "If username is not null, get .length.
      //  If it is null, return null instead of throwing an error."

      //  "If the username is null, set it to 0, else use the length."
      // null ?? 0

      int username = event.username?.length ?? 0;
      int password = event.password?.length ?? 0;

      if (password >= 6) {
        emit(AuthLogInSucess(sucessmessage: 'Login Sucess'));
      } else {
        emit(
          AuthLogInFailure(
            authFailureMessage:
                'Password must bbe greater than or equal to 6 character length',
          ),
        );
      }
    });
  }
}
