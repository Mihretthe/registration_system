import 'package:dartz/dartz.dart';
import 'package:registration_system/core/failure.dart';
import 'package:registration_system/features/applications/domain/entities/application_.dart';
import 'package:registration_system/features/applications/domain/repositories/application_repository.dart';

class GetAllApplicationUsecase {

  ApplicationRepository applicationRepository;

  GetAllApplicationUsecase({required this.applicationRepository});

  Future<Either<Failure, List<Application_>>> call(){
    return applicationRepository.getAllApplication();
  }

}