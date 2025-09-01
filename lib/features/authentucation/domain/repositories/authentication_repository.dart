import 'package:registration_system/core/failure.dart';
import 'package:registration_system/features/authentucation/domain/entities/user.dart';
import 'package:dartz/dartz.dart';

abstract class AuthenticationRepository {

  Future<Either<Failure, User>> login({String? email, String? password});
  Future<Either<Failure, User>> register({String? email, String? password,String?  name, bool? role});
  Future<Either<Failure, void>> logout();


}