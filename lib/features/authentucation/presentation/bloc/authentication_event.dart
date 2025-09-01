abstract class AuthenticationEvent {}

class LoginEvent extends AuthenticationEvent{
  final String email;
  final String password;
  final String role;

  LoginEvent({required this.email, required this.password, required this.role});
}


class RegisterEvent extends AuthenticationEvent{
  final String email;
  final String password;
  final String name;
  final String role;

  RegisterEvent({required this.email, required this.password, required this.name, required this.role});
}

class LogoutEvent extends AuthenticationEvent {}