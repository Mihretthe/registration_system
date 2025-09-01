import 'package:dartz/dartz.dart';
import 'package:registration_system/core/failure.dart';
import 'package:registration_system/features/student/data/data_source/student_remote_data_source.dart';
import 'package:registration_system/features/student/domain/entities/answer.dart';
import 'package:registration_system/features/student/domain/entities/application.dart';
import 'package:registration_system/features/student/domain/repositories/student_repository.dart';


class StudentRepositoryImpl extends StudentRepository {
  final StudentRemoteDataSource remoteDataSource;

  StudentRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<Application>>> getAllApplications() async {
    try {
      final applications = await remoteDataSource.getAllApplications();
      return Right(applications);
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, Answer>> answerApplication({
    String? applicationId,
    String? coverletter,
    String? email,
    String? fullname,
    String? studentId,
  }) async {
    try {
      if (applicationId == null ||
          coverletter == null ||
          email == null ||
          fullname == null ||
          studentId == null) {
        return Left(Failure(message: "All fields are required"));
      }

      final answer = await remoteDataSource.answerApplication(
        applicationId: applicationId,
        coverletter: coverletter,
        email: email,
        fullname: fullname,
        studentId: studentId,
      );

      return Right(answer);
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }
  
  @override
  Future<Either<Failure, List<Answer>>> getAllAnswers() async {
     try {
      final answers = await remoteDataSource.getAllAnswers();
      return Right(answers);
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }
  
  @override
  Future<Either<Failure, Application>> addApplication({String? title, String? description}) async {
    try {
      final answers = await remoteDataSource.addApplication(title: title??'', description: description??'');
      return Right(answers);
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }
}
