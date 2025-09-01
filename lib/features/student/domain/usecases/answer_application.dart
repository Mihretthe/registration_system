import 'package:dartz/dartz.dart';
import 'package:registration_system/core/failure.dart';
import 'package:registration_system/features/student/domain/entities/answer.dart';
import 'package:registration_system/features/student/domain/repositories/student_repository.dart';

class AnswerApplication {
  StudentRepository studentRepository;

  AnswerApplication({required this.studentRepository});

  Future<Either<Failure, Answer>> call({String? applicationId, String? coverletter, String? email, String? fullname, String? studentId}){
    return studentRepository.answerApplication(applicationId: applicationId, email: email, fullname: fullname, studentId: studentId, coverletter: coverletter);
  }
}