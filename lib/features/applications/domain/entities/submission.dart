import 'package:registration_system/features/applications/data/models/submission_model.dart';

class Submission{
  final String id;
  final Map<String, dynamic> answer;
  final String email;
  final DateTime submitterAt;

  Submission({ required this.id, required this.answer, required this.email, required this.submitterAt});


  SubmissionModel toModel(){
    return SubmissionModel( id: id, answer: answer, email: email, submitterAt: submitterAt);
  }
}