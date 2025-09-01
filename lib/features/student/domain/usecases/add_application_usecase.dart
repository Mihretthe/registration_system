import 'package:dartz/dartz.dart';
import 'package:registration_system/core/failure.dart';
import 'package:registration_system/features/student/domain/entities/application.dart';
import 'package:registration_system/features/student/domain/repositories/student_repository.dart';

class AddApplicationUsecase {
  StudentRepository studentRepository;

  AddApplicationUsecase({required this.studentRepository});

  Future<Either<Failure, Application>> call({String? title, String? description}){
    return studentRepository.addApplication(title: title, description: description);
  }
}