import 'package:dartz/dartz.dart';
import 'package:registration_system/core/failure.dart';
import 'package:registration_system/features/applications/domain/entities/submission.dart';
import 'package:registration_system/features/applications/domain/repositories/application_repository.dart';

class SubmitToApplicationUsecase {
  ApplicationRepository applicationRepository;

  SubmitToApplicationUsecase({required this.applicationRepository});

  Future<Either<Failure, Submission>> call({required String applicationId, required Submission submission}){
    return applicationRepository.submitToApplication(applicationId: applicationId, submission: submission);
  }
}