import 'package:dartz/dartz.dart';
import 'package:registration_system/core/failure.dart';
import 'package:registration_system/features/student/domain/entities/application.dart';
import 'package:registration_system/features/student/domain/repositories/student_repository.dart';

class GetAllApplicationsUsecase {
  StudentRepository studentRepository;

  GetAllApplicationsUsecase({required this.studentRepository});

  Future<Either<Failure, List<Application>>> call(){
    return studentRepository.getAllApplications();
  }
}