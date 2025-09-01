// student_events.dart
abstract class StudentEvent {}

// Load all applications
class GetAllApplicationsEvent extends StudentEvent {}

// Answer an application
class AnswerApplicationEvent extends StudentEvent {
  final String applicationId;
  final String coverletter;
  final String email;
  final String fullname;
  final String studentId;

  AnswerApplicationEvent({
    required this.applicationId,
    required this.coverletter,
    required this.email,
    required this.fullname,
    required this.studentId,
  });
}

class GetAllAnswersEvent extends StudentEvent {}

// ✅ New Event for adding an application
class AddApplicationEvent extends StudentEvent {
  final String title;
  final String description;

  AddApplicationEvent({required this.title, required this.description});
}