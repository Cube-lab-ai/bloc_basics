class Authevent {}

class AuthLogInRequested extends Authevent {
  String? username;
  String? password;
  AuthLogInRequested({this.username, this.password});
}
