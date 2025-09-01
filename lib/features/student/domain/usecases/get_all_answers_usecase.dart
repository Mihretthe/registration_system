import 'package:dartz/dartz.dart';
import 'package:registration_system/core/failure.dart';
import 'package:registration_system/features/student/domain/entities/answer.dart';
import 'package:registration_system/features/student/domain/repositories/student_repository.dart';

class GetAllAnswersUsecase {
  StudentRepository studentRepository;

  GetAllAnswersUsecase({required this.studentRepository});

  Future<Either<Failure, List<Answer>>> call(){
    return studentRepository.getAllAnswers();
  }
}