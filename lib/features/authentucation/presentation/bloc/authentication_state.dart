import 'package:registration_system/features/authentucation/domain/entities/user.dart';

abstract class AuthenticationState {}

class AuthenticationInitial extends AuthenticationState{}

class AuthenticationLoading extends AuthenticationState{}

class AuthenticationSuccess extends AuthenticationState{

  final User user;
  AuthenticationSuccess({required this.user});

}

class AuthenticationFailure extends AuthenticationState{
  final String message;

  AuthenticationFailure({required this.message});
}

class LogoutSuccess extends AuthenticationState{}