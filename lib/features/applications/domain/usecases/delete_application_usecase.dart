import 'package:dartz/dartz.dart';
import 'package:registration_system/core/failure.dart';
import 'package:registration_system/features/applications/domain/repositories/application_repository.dart';

class DeleteApplicationUsecase {

  ApplicationRepository applicationRepository;

  DeleteApplicationUsecase({required this.applicationRepository});

  Future<Either<Failure, void>> call({required String applicationId}){
    return applicationRepository.deleteApplication(applicationId: applicationId);
  }

}