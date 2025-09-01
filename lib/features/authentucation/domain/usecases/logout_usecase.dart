import 'package:dartz/dartz.dart';
import 'package:registration_system/core/failure.dart';
import 'package:registration_system/features/authentucation/domain/repositories/authentication_repository.dart';

class LogoutUsecase {
  AuthenticationRepository authenticationRepository;
  LogoutUsecase({required this.authenticationRepository});

  Future<Either<Failure, void>> call(){
    return authenticationRepository.logout();
  }
}