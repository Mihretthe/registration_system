import 'package:registration_system/features/applications/domain/entities/question.dart';

class QuestionModel extends Question{
  final String id;
  final String question;
  final String type;
  final List<String>? options;

  QuestionModel({
    required this.id, 
    required this.question,
    required this.type,
    this.options
  }):super(id: id, question: question, type: type, options: options);

  factory QuestionModel.fromJson(Map<String, dynamic> json){
    print(json);
    return QuestionModel(id: json['id'], question: json['question'], type: json['type'], options: json['options'] != null
        ? List<String>.from(json['options'])
        : null,);
  }

  Map<String, dynamic> toJson(){
    return {
      'id': id,
      'question': question,
      'type': type,
      'options': options
    };
  }

  Question toEntity(){
    return Question(id: id, question: question, type: type, options: options);
  }
}