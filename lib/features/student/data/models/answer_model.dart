import 'package:registration_system/features/student/domain/entities/answer.dart';

class AnswerModel extends Answer{
  final String applicationId;
  final String coverletter;
  final String email;
  final String fullname;
  final String studentId;

  AnswerModel({required this.applicationId, required this.coverletter, required this.email, required this.fullname, required this.studentId}):super(applicationId: applicationId, email: email, studentId: studentId, fullname: fullname, coverletter: coverletter);


  factory AnswerModel.fromJson(Map<String, dynamic> json){
    return AnswerModel(applicationId: json['applicationId'], coverletter: json['coverletter'], email: json['email'], fullname: json['fullname'], studentId: json['studentId']);
  }

  Map<String, dynamic> toJson(){
    return {
      'applicationId':applicationId,
      'coverletter': coverletter,
      'email': email,
      'fullname': fullname,
      'studentId': studentId
    };
  }

}