import 'package:dartz/dartz.dart';
import 'package:registration_system/core/failure.dart';
import 'package:registration_system/features/authentucation/data/data_source/authentication_remote_data_source.dart';
import 'package:registration_system/features/authentucation/domain/entities/user.dart';
import 'package:registration_system/features/authentucation/domain/repositories/authentication_repository.dart';

class AuthenticationRepositoryImpl extends AuthenticationRepository {

  AuthenticationRemoteDataSource authenticationRemoteDataSource;

  AuthenticationRepositoryImpl({required this.authenticationRemoteDataSource});

  @override
  Future<Either<Failure, User>> login({String? email, String? password, String? role}) async {
    try{

      final result = await authenticationRemoteDataSource.login(email ?? '', password ?? '', role ?? '');
      return result;

    } catch (e){
      throw Exception(e);
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {

    try{
      final result = await authenticationRemoteDataSource.logout();
      return result;
    } catch (e){
      throw Exception(e);
    }
  }

  @override
  Future<Either<Failure, User>> register({String? email, String? name,String? password,String? role}) async {
    try{

      final result = await authenticationRemoteDataSource.register(email ?? '', password ?? '', name ?? '', role ?? '');
      return result;
    } catch (e){
      throw Exception(e);
    }
  }
}