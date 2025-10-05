import 'package:dartz/dartz.dart';
import 'package:registration_system/core/failure.dart';
import 'package:registration_system/features/applications/domain/entities/application_.dart';
import 'package:registration_system/features/applications/domain/repositories/application_repository.dart';

class UpdateApplicationUsecase {
  ApplicationRepository applicationRepository;

  UpdateApplicationUsecase({required this.applicationRepository});

  Future<Either<Failure, void>> call({required Application_ application}){
    return applicationRepository.updateApplication(application: application);
  }
}