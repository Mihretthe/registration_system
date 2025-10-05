import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:registration_system/features/applications/domain/usecases/create_application_usecase.dart';
import 'package:registration_system/features/applications/domain/usecases/delete_application_usecase.dart';
import 'package:registration_system/features/applications/domain/usecases/get_all_application_usecase.dart';
import 'package:registration_system/features/applications/domain/usecases/get_application_by_id_usecase.dart';
import 'package:registration_system/features/applications/domain/usecases/get_submissions_for_application_usecase.dart';
import 'package:registration_system/features/applications/domain/usecases/submit_to_application_usecase.dart';
import 'package:registration_system/features/applications/domain/usecases/update_application_usecase.dart';
import 'application_event.dart';
import 'application_state.dart';

class ApplicationBloc extends Bloc<ApplicationEvent, ApplicationState> {
  final GetAllApplicationUsecase getAllApplicationUsecase;
  final GetApplicationByIdUsecase getApplicationByIdUsecase;
  final CreateApplicationUsecase createApplicationUsecase;
  final UpdateApplicationUsecase updateApplicationUsecase;
  final DeleteApplicationUsecase deleteApplicationUsecase;
  final GetSubmissionsForApplicationUsecase getSubmissionsForApplicationUsecase;
  final SubmitToApplicationUsecase submitToApplicationUsecase;

  ApplicationBloc({
    required this.createApplicationUsecase,
    required this.deleteApplicationUsecase,
    required this.getAllApplicationUsecase,
    required this.getApplicationByIdUsecase,
    required this.getSubmissionsForApplicationUsecase,
    required this.submitToApplicationUsecase,
    required this.updateApplicationUsecase,
  }) : super(ApplicationInitial()) {
    on<LoadApplications>(_onLoadApplications);
    on<LoadApplicationById>(_onLoadApplicationById);
    on<CreateApplication>(_onCreateApplication);
    on<UpdateApplication>(_onUpdateApplication);
    on<DeleteApplication>(_onDeleteApplication);
    on<LoadSubmissions>(_onLoadSubmissions);
    on<SubmitApplication>(_onSubmitApplication);
  }

  Future<void> _onLoadApplications(LoadApplications event, Emitter<ApplicationState> emit) async {
    emit(ApplicationLoading());
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      emit(ApplicationError('No authenticated user found. Please log in.'));
      return;
    }

    try {
      // Fetch collegeId from user profile
      final userDoc = await FirebaseFirestore.instance.collection('users').doc(user.uid).get();
      if (!userDoc.exists) {
        emit(ApplicationError('User profile not found.'));
        return;
      }
      final collegeId = userDoc.data()?['uid'] as String? ?? '';
      if (collegeId.isEmpty) {
        emit(ApplicationError('College ID not found in profile.'));
        return;
      }

      // Note: Update your GetAllApplicationUsecase to accept collegeId and filter accordingly
      // For now, assuming it doesn't, so this will get all - fix as per notes
      final result = await getAllApplicationUsecase(); // TODO: Pass collegeId when updated
      result.fold(
        (failure) => emit(ApplicationError(failure.message)),
        (applications) => emit(ApplicationsLoaded(applications)),
      );
    } catch (e) {
      emit(ApplicationError('Error loading applications: ${e.toString()}'));
    }
  }

  Future<void> _onLoadApplicationById(LoadApplicationById event, Emitter<ApplicationState> emit) async {
    emit(ApplicationLoading());
    final result = await getApplicationByIdUsecase(applicationId: event.applicationId);
    result.fold(
      (failure) => emit(ApplicationError(failure.message)),
      (application) => emit(ApplicationLoaded(application)),
    );
  }

  Future<void> _onCreateApplication(CreateApplication event, Emitter<ApplicationState> emit) async {
    emit(ApplicationLoading());
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      emit(ApplicationError('No authenticated user found. Please log in.'));
      return;
    }

    try {
      // Fetch collegeId from user profile
      final userDoc = await FirebaseFirestore.instance.collection('users').doc(user.uid).get();
      if (!userDoc.exists) {
        emit(ApplicationError('User profile not found.'));
        return;
      }
      final collegeId = userDoc.data()?['uid'] as String? ?? '';
      if (collegeId.isEmpty) {
        emit(ApplicationError('College ID not found in profile.'));
        return;
      }

      // Set collegeId on the application
      final updatedApplication = event.application;
      updatedApplication.collegeId = collegeId; 
      print("application with college id: ${updatedApplication}");

      final result = await createApplicationUsecase(application: event.application);
      print("result: ${result}");
      result.fold(
        (failure) => emit(ApplicationError(failure.message)),
        (application) => emit(ApplicationCreated(application)),
      );
    } catch (e) {
      emit(ApplicationError('Error creating application: ${e.toString()}'));
    }
  }

  Future<void> _onUpdateApplication(UpdateApplication event, Emitter<ApplicationState> emit) async {
    emit(ApplicationLoading());
    final result = await updateApplicationUsecase(application: event.application);
    result.fold(
      (failure) => emit(ApplicationError(failure.message)),
      (_) => emit(ApplicationUpdated()),
    );
  }

  Future<void> _onDeleteApplication(DeleteApplication event, Emitter<ApplicationState> emit) async {
    emit(ApplicationLoading());
    final result = await deleteApplicationUsecase(applicationId: event.applicationId);
    result.fold(
      (failure) => emit(ApplicationError(failure.message)),
      (_) => emit(ApplicationDeleted()),
    );
  }

  Future<void> _onLoadSubmissions(LoadSubmissions event, Emitter<ApplicationState> emit) async {
    emit(ApplicationLoading());
    final result = await getSubmissionsForApplicationUsecase(applicationId: event.applicationId);
    result.fold(
      (failure) => emit(ApplicationError(failure.message)),
      (submissions) => emit(SubmissionsLoaded(submissions)),
    );
  }

  Future<void> _onSubmitApplication(SubmitApplication event, Emitter<ApplicationState> emit) async {
    emit(ApplicationLoading());
    final result = await submitToApplicationUsecase(
      applicationId: event.applicationId,
      submission: event.submission,
    );
    result.fold(
      (failure) => emit(ApplicationError(failure.message)),
      (submission) => emit(SubmissionSuccess(submission)),
    );
  }
}