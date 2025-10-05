
import 'package:registration_system/features/applications/domain/entities/application_.dart';
import 'package:registration_system/features/applications/domain/entities/submission.dart';

abstract class ApplicationState  {
  const ApplicationState();

  @override
  List<Object?> get props => [];
}

// Initial state
class ApplicationInitial extends ApplicationState {}

// Loading state
class ApplicationLoading extends ApplicationState {}

// Error state
class ApplicationError extends ApplicationState {
  final String message;
  const ApplicationError(this.message);

  @override
  List<Object?> get props => [message];
}

// Success states
class ApplicationsLoaded extends ApplicationState {
  final List<Application_> applications;
  const ApplicationsLoaded(this.applications);

  @override
  List<Object?> get props => [applications];
}

class  ApplicationLoaded extends ApplicationState {
  final Application_ application;
  const ApplicationLoaded(this.application);

  @override
  List<Object?> get props => [application];
}

class ApplicationCreated extends ApplicationState {
  final Application_ application;
  const ApplicationCreated(this.application);

  @override
  List<Object?> get props => [application];
}

class ApplicationUpdated extends ApplicationState {}

class ApplicationDeleted extends ApplicationState {}

class SubmissionsLoaded extends ApplicationState {
  final List<Submission> submissions;
  const SubmissionsLoaded(this.submissions);

  @override
  List<Object?> get props => [submissions];
}

class SubmissionSuccess extends ApplicationState {
  final Submission submission;
  const SubmissionSuccess(this.submission);

  @override
  List<Object?> get props => [submission];
}
