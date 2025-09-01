import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:registration_system/features/student/domain/usecases/add_application_usecase.dart';
import 'package:registration_system/features/student/domain/usecases/get_all_answers_usecase.dart';
import 'package:registration_system/features/student/domain/usecases/get_all_applications_usecase.dart';
import 'package:registration_system/features/student/domain/usecases/answer_application.dart';
import 'package:registration_system/features/student/presentation/bloc/student_events.dart';
import 'package:registration_system/features/student/presentation/bloc/student_states.dart';

class StudentBloc extends Bloc<StudentEvent, StudentState> {
  final GetAllApplicationsUsecase getAllApplicationsUsecase;
  final AnswerApplication answerApplicationUsecase;
  final GetAllAnswersUsecase getAllAnswersUsecase;
  final AddApplicationUsecase addApplicationUsecase;

  StudentBloc({
    required this.getAllApplicationsUsecase,
    required this.answerApplicationUsecase,
    required this.getAllAnswersUsecase,
    required this.addApplicationUsecase,
  }) : super(StudentInitial()) {
    // Event: GetAllApplicationsEvent
    on<GetAllApplicationsEvent>((event, emit) async {
      emit(StudentLoading());
      final result = await getAllApplicationsUsecase();
      result.fold(
        (failure) => emit(StudentError(failure.message)),
        (applications) => emit(StudentApplicationsLoaded(applications)),
      );
    });

    // Event: AnswerApplicationEvent
    on<AnswerApplicationEvent>((event, emit) async {
      emit(StudentLoading());
      final result = await answerApplicationUsecase(
        applicationId: event.applicationId,
        coverletter: event.coverletter,
        email: event.email,
        fullname: event.fullname,
        studentId: event.studentId,
      );
      result.fold(
        (failure) => emit(StudentError(failure.message)),
        (answer) => emit(StudentAnswerSubmitted(answer)),
      );
    });

    // Event: GetAllAnswersEvent
    on<GetAllAnswersEvent>((event, emit) async {
      emit(StudentLoading());
      final result = await getAllAnswersUsecase();
      result.fold(
        (failure) => emit(StudentError(failure.message)),
        (answers) => emit(StudentAnswersLoaded(answers)),
      );
    });

    // ✅ New Event Listener for adding an application
    on<AddApplicationEvent>((event, emit) async {
      emit(StudentLoading());
      final result = await addApplicationUsecase(
        title: event.title,
        description: event.description,
      );
      result.fold(
        (failure) => emit(StudentError(failure.message)),
        (application) => emit(ApplicationAdded(application)),
      );
    });
  }
}