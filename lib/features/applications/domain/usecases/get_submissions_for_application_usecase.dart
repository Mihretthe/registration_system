import 'package:dartz/dartz.dart';
import 'package:registration_system/core/failure.dart';
import 'package:registration_system/features/applications/domain/entities/submission.dart';
import 'package:registration_system/features/applications/domain/repositories/application_repository.dart';

class GetSubmissionsForApplicationUsecase {

  ApplicationRepository applicationRepository;

  GetSubmissionsForApplicationUsecase({required this.applicationRepository});

  Future<Either<Failure, List<Submission>>> call({required String applicationId}){
    return applicationRepository.getSubmissionsForApplication(applicationId: applicationId);
  }

}