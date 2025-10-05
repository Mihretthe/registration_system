import 'package:dartz/dartz.dart';
import 'package:registration_system/core/failure.dart';
import 'package:registration_system/features/applications/domain/entities/application_.dart';
import 'package:registration_system/features/applications/domain/repositories/application_repository.dart';

class CreateApplicationUsecase {

  ApplicationRepository applicationRepository;

  CreateApplicationUsecase({required this.applicationRepository});

  Future<Either<Failure, Application_>> call({required Application_ application}){
    print("From create application usecase: ${application}");
    return applicationRepository.createApplication(application: application);
  }

}