import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:registration_system/core/failure.dart';
import 'package:registration_system/features/applications/data/data_sources/application_remote_data_source.dart';
import 'package:registration_system/features/applications/domain/entities/application_.dart';
import 'package:registration_system/features/applications/domain/entities/submission.dart';
import 'package:registration_system/features/applications/domain/repositories/application_repository.dart';

class ApplicationRepositoryImpl extends ApplicationRepository {
  final ApplicationRemoteDataSource applicationRemoteDataSource;

  ApplicationRepositoryImpl({required this.applicationRemoteDataSource});

  @override
  Future<Either<Failure, Application_>> createApplication({required Application_ application}) async {
    try {
      final result = await applicationRemoteDataSource.createApplication(application: application.toModel());
      print("From application repository: ${result} ${application.collegeId}");
      return Right(result.toEntity());
    } on FirebaseException catch (e) {
      return Left(Failure(message: '${e.code}: ${e.message ?? 'Unknown Firestore error'}'));
    } catch (e) {
      print(e);
      return Left(Failure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteApplication({required String applicationId}) async {
    try {
      await applicationRemoteDataSource.deleteApplication(applicationId: applicationId);
      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(Failure(message: '${e.code}: ${e.message ?? 'Unknown Firestore error'}'));
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Application_>>> getAllApplication() async {
    try {
      final result = await applicationRemoteDataSource.getAllApplications();
      return Right(result.map((r) => r.toEntity()).toList());
    } on FirebaseException catch (e) {
      return Left(Failure(message: '${e.code}: ${e.message ?? 'Unknown Firestore error'}'));
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, Application_>> getApplicationById({required String applicationId}) async {
    try {
      final result = await applicationRemoteDataSource.getApplicationById(applicationId: applicationId);
      return Right(result.toEntity());
    } on FirebaseException catch (e) {
      return Left(Failure(message: '${e.code}: ${e.message ?? 'Unknown Firestore error'}'));
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Submission>>> getSubmissionsForApplication({required String applicationId}) async {
    try {
      final result = await applicationRemoteDataSource.getSubmissionsForApplication(applicationId: applicationId);
      return Right(result.map((r) => r.toEntity()).toList());
    } on FirebaseException catch (e) {
      return Left(Failure(message: '${e.code}: ${e.message ?? 'Unknown Firestore error'}'));
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, Submission>> submitToApplication({required String applicationId, required Submission submission}) async {
    try {
      final result = await applicationRemoteDataSource.submitToApplication(applicationId: applicationId, submission: submission.toModel());
      return Right(result.toEntity());
    } on FirebaseException catch (e) {
      return Left(Failure(message: '${e.code}: ${e.message ?? 'Unknown Firestore error'}'));
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateApplication({required Application_ application}) async {
    try {
      await applicationRemoteDataSource.updateApplication(application: application.toModel());
      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(Failure(message: '${e.code}: ${e.message ?? 'Unknown Firestore error'}'));
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }
}