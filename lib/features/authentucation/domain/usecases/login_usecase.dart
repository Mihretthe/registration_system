import 'package:dartz/dartz.dart';
import 'package:registration_system/core/failure.dart';
import 'package:registration_system/features/authentucation/domain/entities/user.dart';
import 'package:registration_system/features/authentucation/domain/repositories/authentication_repository.dart';

class LoginUsecase {
  AuthenticationRepository authenticationRepository;
  LoginUsecase({required this.authenticationRepository});

  Future<Either<Failure, User>> call({String? email, String? password}){
    return authenticationRepository.login(email: email,password:  password);
  }
}