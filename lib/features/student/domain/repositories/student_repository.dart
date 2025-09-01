import 'package:dartz/dartz.dart';
import 'package:registration_system/core/failure.dart';
import 'package:registration_system/features/student/domain/entities/answer.dart';
import 'package:registration_system/features/student/domain/entities/application.dart';

abstract class StudentRepository {

  Future<Either<Failure, List<Application>>> getAllApplications();
  Future<Either<Failure, Answer>> answerApplication({String? applicationId, String? coverletter, String? email, String? fullname, String? studentId});

  Future<Either<Failure, List<Answer>>> getAllAnswers();
  Future<Either<Failure, Application>> addApplication({String? title, String? description});
  

}