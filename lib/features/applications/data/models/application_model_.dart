import 'package:registration_system/features/applications/data/models/question_model.dart';
import 'package:registration_system/features/applications/domain/entities/application_.dart';

class ApplicationModel_ extends Application_ {
  final String id;
  final String collegeId;
  final String description;
  final String title;
  final String email;
  final DateTime deadline;
  final int fee;
  final int maxApplicants;
  final String paymentNumber;
  final List<QuestionModel> questions;

  ApplicationModel_({
    required this.id,
    required this.collegeId,
    required this.deadline,
    required this.description,
    required this.email,
    required this.fee,
    required this.maxApplicants,
    required this.paymentNumber,
    required this.questions,
    required this.title,
  }) : super(
          id: id,
         collegeId: collegeId,
         deadline: deadline,
         description: description,
         email: email,
         fee: fee,
         maxApplicants: maxApplicants,
         paymentNumber: paymentNumber,
         questions: questions,
         title: title,
       );

  factory ApplicationModel_.fromJson(Map<String, dynamic> json, String id) {
    print(json);
    return ApplicationModel_(
      id: id,
      collegeId: json['collegeId'],
      deadline: DateTime.parse(json['deadline']),
      description: json['description'],
      email: json['email'],
      fee: json['fee'],
      maxApplicants: json['maxApplicants'],
      paymentNumber: json['paymentNumber'],
      questions:(json['questions'] as List<dynamic>)
        .map((q) => QuestionModel.fromJson(q as Map<String, dynamic>))
        .toList()
        .cast<QuestionModel>(), 
      title: json['title'],
    );
  }

  Map<String, dynamic> toJson() {
  return {
    'id': id,
    'collegeId': collegeId,
    'deadline': deadline.toIso8601String(), // convert DateTime to string
    'description': description,
    'email': email,
    'fee': fee,
    'maxApplicants': maxApplicants,
    'paymentNumber': paymentNumber,
    'questions': questions.map((q) => q.toJson()).toList(), // convert each question to JSON
    'title': title,
  };
}

Application_ toEntity(){
  return Application_( id: id, collegeId: collegeId, deadline: deadline, description: description, email: email, fee: fee, maxApplicants: maxApplicants, paymentNumber: paymentNumber, questions: questions.map((q) => q.toEntity()).toList(), title: title);
}
  

}
