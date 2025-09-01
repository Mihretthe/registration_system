// student_states.dart
import 'package:registration_system/features/student/domain/entities/application.dart';
import 'package:registration_system/features/student/domain/entities/answer.dart';

abstract class StudentState {}

class StudentInitial extends StudentState {}

class StudentLoading extends StudentState {}

class StudentApplicationsLoaded extends StudentState {
  final List<Application> applications;

  StudentApplicationsLoaded(this.applications);
}

class StudentAnswerSubmitted extends StudentState {
  final Answer answer;

  StudentAnswerSubmitted(this.answer);
}

class StudentError extends StudentState {
  final String message;

  StudentError(this.message);
}

class StudentAnswersLoaded extends StudentState {
  final List<Answer> answers;

  StudentAnswersLoaded(this.answers);
}

// ✅ New State for confirming an application has been added
class ApplicationAdded extends StudentState {
  final Application application;

  ApplicationAdded(this.application);
}