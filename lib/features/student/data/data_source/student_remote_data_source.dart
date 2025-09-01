import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:registration_system/core/failure.dart';
import 'package:registration_system/features/student/domain/entities/application.dart';
import 'package:registration_system/features/student/domain/entities/answer.dart';

abstract class StudentRemoteDataSource {
  Future<List<Application>> getAllApplications();
  Future<Answer> answerApplication({
    required String applicationId,
    required String coverletter,
    required String email,
    required String fullname,
    required String studentId,
  });

  Future<List<Answer>> getAllAnswers(); // ✅ new method
  Future<Application> addApplication({required String title, required String description}); // ✅ new method
}

class StudentRemoteDataSourceImpl implements StudentRemoteDataSource {
  final FirebaseFirestore firestore;

  StudentRemoteDataSourceImpl({required this.firestore});

  @override
  Future<List<Application>> getAllApplications() async {
    try {
      final snapshot = await firestore.collection('applications').get();

      final applications = snapshot.docs.map((doc) {
        final data = doc.data();
        return Application(
          collegeId: 'college',
          title: data['title'] ?? '',
          description: data['description'] ?? '',
        );
      }).toList();

      return applications;
    } catch (e) {
      throw Exception('Failed to fetch applications: $e');
    }
  }

  @override
  Future<Answer> answerApplication({
    required String applicationId,
    required String coverletter,
    required String email,
    required String fullname,
    required String studentId,
  }) async {
    try {
      final docRef = await firestore.collection('answers').add({
        'applicationId': applicationId,
        'coverletter': coverletter,
        'email': email,
        'fullname': fullname,
        'studentId': studentId,
      });

      return Answer(
        
        applicationId: applicationId,
        coverletter: coverletter,
        email: email,
        fullname: fullname,
        studentId: studentId,
      );
    } catch (e) {
      throw Exception('Failed to submit answer: $e');
    }
  }

  @override
  Future<List<Answer>> getAllAnswers() async {
    try {
      final snapshot = await firestore.collection('answers').get();

      final answers = snapshot.docs.map((doc) {
        final data = doc.data();
        return Answer(
          
          applicationId: data['applicationId'] ?? '',
          coverletter: data['coverletter'] ?? '',
          email: data['email'] ?? '',
          fullname: data['fullname'] ?? '',
          studentId: data['studentId'] ?? '',
        );
      }).toList();

      return answers;
    } catch (e) {
      throw Exception('Failed to fetch answers: $e');
    }
  }
  
  @override
  Future<Application> addApplication({required String title, required String description}) async {
    try {
      final docRef = await firestore.collection('applications').add({
        'title': title,
        'description': description,
      });

      return Application(
        collegeId: 'college',
        title: title,
        description: description,
      );
    } catch (e) {
      throw Exception('Failed to add application: $e');
    }
  }
}
