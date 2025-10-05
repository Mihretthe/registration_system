import 'package:dartz/dartz.dart';
import 'package:registration_system/core/failure.dart';
import 'package:registration_system/features/applications/domain/entities/application_.dart';
import 'package:registration_system/features/applications/domain/entities/submission.dart';

abstract class ApplicationRepository {

  Future<Either<Failure, Application_>> createApplication({required Application_ application}); 
  Future<Either<Failure, List<Application_>>> getAllApplication(); 
  Future<Either<Failure, Application_>> getApplicationById({required String applicationId});
  Future<Either<Failure, List<Submission>>> getSubmissionsForApplication({required String applicationId}); 
  Future<Either<Failure, Submission>> submitToApplication({required String applicationId, required Submission submission});
  Future<Either<Failure, void>> deleteApplication({required String applicationId}); 
  Future<Either<Failure, void>> updateApplication({required Application_ application}); 

}