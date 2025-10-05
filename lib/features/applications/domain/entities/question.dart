import 'package:registration_system/features/applications/data/models/question_model.dart';

class Question {
  final String id;
  final String question;
  final String type;
  final List<String>? options;

  Question({
    required this.id,
    required this.question,
    required this.type,
    this.options,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'question': question,
      'type': type,
      'options': options,
    };
  }
  QuestionModel toModel(){
    return QuestionModel(id: id, question: question, type: type, options: options);
  }
}