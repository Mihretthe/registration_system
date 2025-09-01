import 'package:dartz/dartz.dart';
import 'package:registration_system/core/failure.dart';
import 'package:registration_system/features/authentucation/domain/entities/user.dart';
import 'package:registration_system/features/authentucation/domain/repositories/authentication_repository.dart';

class RegisterUsecase {
  AuthenticationRepository authenticationRepository;

  RegisterUsecase({required this.authenticationRepository});

  Future<Either<Failure, User>> call({String? email, String? password, String? role, String? name}){
    return authenticationRepository.register(email: email,password:  password,role: role, name: name);
  }
}