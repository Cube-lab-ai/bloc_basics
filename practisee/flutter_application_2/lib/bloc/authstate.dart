class Authstate {}

class AuthInitial extends Authstate {}

class AuthLogInSucess extends Authstate {
  String? sucessmessage;
  AuthLogInSucess({this.sucessmessage});
}

class AuthLogInFailure extends Authstate {
  String? authFailureMessage;
  AuthLogInFailure({this.authFailureMessage});
}
