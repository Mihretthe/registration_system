import 'package:registration_system/features/applications/domain/entities/application_.dart';
import 'package:registration_system/features/applications/domain/entities/submission.dart';

abstract class ApplicationEvent {
  const ApplicationEvent();

  @override
  List<Object?> get props => [];
}

// Fetch all applications
class LoadApplications extends ApplicationEvent {}

// Fetch application by ID
class LoadApplicationById extends ApplicationEvent {
  final String applicationId;
  const LoadApplicationById(this.applicationId);

  @override
  List<Object?> get props => [applicationId];
}

// Create application
class CreateApplication extends ApplicationEvent {
  final Application_ application;
  const CreateApplication(this.application);

  @override
  List<Object?> get props => [application];
}

// Update application
class UpdateApplication extends ApplicationEvent {
  final Application_ application;
  const UpdateApplication(this.application);

  @override
  List<Object?> get props => [application];
}

// Delete application
class DeleteApplication extends ApplicationEvent {
  final String applicationId;
  const DeleteApplication(this.applicationId);

  @override
  List<Object?> get props => [applicationId];
}

// Load submissions for an application
class LoadSubmissions extends ApplicationEvent {
  final String applicationId;
  const LoadSubmissions(this.applicationId);

  @override
  List<Object?> get props => [applicationId];
}

// Submit to an application
class SubmitApplication extends ApplicationEvent {
  final String applicationId;
  final Submission submission;
  const SubmitApplication({required this.applicationId, required this.submission});

  @override
  List<Object?> get props => [applicationId, submission];
}
