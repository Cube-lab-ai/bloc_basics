abstract class Authevent {}

class AuthLoginRequested extends Authevent {
  String username;
  String passowrd;
  AuthLoginRequested({required this.username, required this.passowrd});
}
