import 'package:dartz/dartz.dart';
import 'package:registration_system/core/failure.dart';
import 'package:registration_system/features/applications/domain/entities/application_.dart';
import 'package:registration_system/features/applications/domain/repositories/application_repository.dart';

class GetApplicationByIdUsecase {

  ApplicationRepository applicationRepository;

  GetApplicationByIdUsecase({required this.applicationRepository});

  Future<Either<Failure, Application_>> call({required String applicationId}){
    return applicationRepository.getApplicationById(applicationId: applicationId);
  }

}