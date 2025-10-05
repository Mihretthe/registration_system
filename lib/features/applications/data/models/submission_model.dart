import 'package:registration_system/features/applications/domain/entities/submission.dart';

class SubmissionModel extends Submission {
  final String id;
  final Map<String, dynamic> answer;
  final String email;
  final DateTime submitterAt;

  SubmissionModel({
    required this.id,
    required this.answer,
    required this.email,
    required this.submitterAt
  }):super( id: id, answer: answer, email: email, submitterAt: submitterAt);


  factory SubmissionModel.fromJson(Map<String, dynamic> json, String id){
    return SubmissionModel(id: id, answer: Map<String, dynamic>.from(json['answer'] ?? {}), email: json['email'], submitterAt: DateTime.parse(json['submitterAt']));
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'answer': answer,
      'email': email,
      'submitterAt': submitterAt.toIso8601String(),
    };
  }

  Submission toEntity(){
    return Submission( id: id, answer: answer, email: email, submitterAt: submitterAt);
  }

}