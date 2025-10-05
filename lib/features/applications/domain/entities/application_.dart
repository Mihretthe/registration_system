import 'package:registration_system/features/applications/data/models/application_model_.dart';
import 'package:registration_system/features/applications/domain/entities/question.dart';

class Application_ {
  final String id;
  final String title;
  final String description;
  final String email;
  final DateTime deadline;
  final int fee;
  final int maxApplicants;
  final String paymentNumber;
  final List<Question> questions;
   String collegeId;

  Application_({
    required this.id,
    required this.title,
    required this.description,
    required this.email,
    required this.deadline,
    required this.fee,
    required this.maxApplicants,
    required this.paymentNumber,
    required this.questions,
    required this.collegeId,
  });

  // Create a copyWith method for updating fields
  Application_ copyWith({
    String? id,
    String? title,
    String? description,
    String? email,
    DateTime? deadline,
    int? fee,
    int? maxApplicants,
    String? paymentNumber,
    List<Question>? questions,
    String? collegeId,
  }) {
    return Application_(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      email: email ?? this.email,
      deadline: deadline ?? this.deadline,
      fee: fee ?? this.fee,
      maxApplicants: maxApplicants ?? this.maxApplicants,
      paymentNumber: paymentNumber ?? this.paymentNumber,
      questions: questions ?? this.questions,
      collegeId: collegeId ?? this.collegeId,
    );
  }

  // Convert to Firestore-compatible map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'email': email,
      'deadline': deadline.toIso8601String(), // Firestore stores dates as ISO strings
      'fee': fee,
      'maxApplicants': maxApplicants,
      'paymentNumber': paymentNumber,
      'questions': questions.map((q) => q.toMap()).toList(),
      'collegeId': collegeId,
      'createdAt': DateTime.now().toIso8601String(),
    };
  }

    ApplicationModel_ toModel() {
    return ApplicationModel_(
      id: id,
      collegeId: collegeId,
      deadline: deadline,
      description: description,
      email: email,
      fee: fee,
      maxApplicants: maxApplicants,
      paymentNumber: paymentNumber,
      questions: questions.map((q) => q.toModel()).toList(),
      title: title,
    );
  }
}