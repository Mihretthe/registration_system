import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:registration_system/core/failure.dart';
import 'package:registration_system/features/applications/data/models/application_model_.dart';
import 'package:registration_system/features/applications/data/models/submission_model.dart';

abstract class ApplicationRemoteDataSource {
  Future<ApplicationModel_> createApplication({required ApplicationModel_ application});
  Future<List<ApplicationModel_>> getAllApplications();
  Future<ApplicationModel_> getApplicationById({required String applicationId});
  Future<List<SubmissionModel>> getSubmissionsForApplication({required String applicationId});
  Future<SubmissionModel> submitToApplication({required String applicationId, required SubmissionModel submission});
  Future<void> deleteApplication({required String applicationId});
  Future<void> updateApplication({required ApplicationModel_ application});
}

class ApplicationRemoteDataSourceImpl implements ApplicationRemoteDataSource {
  final FirebaseFirestore firestore;

  ApplicationRemoteDataSourceImpl({required this.firestore});

  @override
  Future<ApplicationModel_> createApplication({required ApplicationModel_ application}) async {
    try {
      final docRef = await firestore.collection('applications_').add(application.toJson());
      print("to json: ${application.toJson()}");
      return ApplicationModel_.fromJson(application.toJson(), docRef.id);
    } catch (e) {
      print("from remote data source: ${e}");
      throw Failure(message: 'Failed to create application: $e');
    }
  }

  @override
  Future<List<ApplicationModel_>> getAllApplications() async {
    try {
      final querySnapshot = await firestore.collection('applications_').get();
      print("********************************************************************");
      print(querySnapshot.docs[1].data());
      print("********************************************************************");
      return querySnapshot.docs
          .map((doc) => ApplicationModel_.fromJson(doc.data(), doc.id))
          .toList();
    } catch (e) {
            print("********************************************************************");

      print(e);
            print("********************************************************************");

      throw Failure(message: 'Failed to fetch applications: $e');
    }
  }

  @override
  Future<ApplicationModel_> getApplicationById({required String applicationId}) async {
    try {
      final doc = await firestore.collection('applications_').doc(applicationId).get();
      if (!doc.exists) throw Failure(message: 'Application not found');
      return ApplicationModel_.fromJson(doc.data()!, doc.id);
    } catch (e) {
      throw Failure(message: 'Failed to fetch application by ID: $e');
    }
  }

  @override
  Future<void> updateApplication({required ApplicationModel_ application}) async {
    try {
      await firestore.collection('applications_').doc(application.id).update(application.toJson());
    } catch (e) {
      throw Failure(message: 'Failed to update application: $e');
    }
  }

  @override
  Future<void> deleteApplication({required String applicationId}) async {
    try {
      await firestore.collection('applications_').doc(applicationId).delete();
    } catch (e) {
      throw Failure(message: 'Failed to delete application: $e');
    }
  }

  @override
  Future<List<SubmissionModel>> getSubmissionsForApplication({required String applicationId}) async {
    try {
      final snapshot = await firestore
          .collection('applications_')
          .doc(applicationId)
          .collection('submissions')
          .get();
      return snapshot.docs
          .map((doc) => SubmissionModel.fromJson(doc.data(), doc.id))
          .toList();
    } catch (e) {
      throw Failure(message: 'Failed to fetch submissions: $e');
    }
  }

  @override
  Future<SubmissionModel> submitToApplication({required String applicationId, required SubmissionModel submission}) async {
    try {
      final docRef = await firestore
          .collection('applications_')
          .doc(applicationId)
          .collection('submissions')
          .add(submission.toJson());
      return SubmissionModel.fromJson(submission.toJson(), docRef.id);
    } catch (e) {
      throw Failure(message: 'Failed to submit to application: $e');
    }
  }
}
