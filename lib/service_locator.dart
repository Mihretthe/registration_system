import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:get_it/get_it.dart';
import 'package:registration_system/features/authentucation/data/data_source/authentication_remote_data_source.dart';
import 'package:registration_system/features/authentucation/data/repositories/authentication_repository_impl.dart';
import 'package:registration_system/features/authentucation/domain/repositories/authentication_repository.dart';
import 'package:registration_system/features/authentucation/domain/usecases/login_usecase.dart';
import 'package:registration_system/features/authentucation/domain/usecases/logout_usecase.dart';
import 'package:registration_system/features/authentucation/domain/usecases/register_usecase.dart';
import 'package:registration_system/features/authentucation/presentation/bloc/authentication_bloc.dart';
import 'package:registration_system/features/student/data/data_source/student_remote_data_source.dart';
import 'package:registration_system/features/student/data/repositories/student_repository_impl.dart';
import 'package:registration_system/features/student/domain/repositories/student_repository.dart';
import 'package:registration_system/features/student/domain/usecases/add_application_usecase.dart';
import 'package:registration_system/features/student/domain/usecases/answer_application.dart';
import 'package:registration_system/features/student/domain/usecases/get_all_answers_usecase.dart';
import 'package:registration_system/features/student/domain/usecases/get_all_applications_usecase.dart';
import 'package:registration_system/features/student/presentation/bloc/student_bloc.dart';

final getIt = GetIt.instance;

Future<void> setUp() async{

  // Register FirebaseAuth as a singleton
  getIt.registerLazySingleton<fb.FirebaseAuth>(() => fb.FirebaseAuth.instance);
  getIt.registerLazySingleton<FirebaseFirestore>(() => FirebaseFirestore.instance);


  // Register AuthenticationRemoteDataSource
  getIt.registerLazySingleton<AuthenticationRemoteDataSource>(
    () => AuthenticationRemoteDataSourceImpl(firebaseAuth: getIt(), firestore: getIt()),
  );
  getIt.registerLazySingleton<AuthenticationRepository>(() => AuthenticationRepositoryImpl(authenticationRemoteDataSource: getIt()));
  getIt.registerLazySingleton(() => LoginUsecase(authenticationRepository: getIt()));
  getIt.registerLazySingleton(() => RegisterUsecase(authenticationRepository: getIt()));
  getIt.registerLazySingleton(() => LogoutUsecase(authenticationRepository: getIt()));

  getIt.registerLazySingleton(() => AuthenticationBloc(loginUsecase: getIt(), logoutUsecase: getIt(), registerUsecase: getIt()));


  getIt.registerLazySingleton<StudentRemoteDataSource>(() => StudentRemoteDataSourceImpl(firestore: getIt()));
  getIt.registerLazySingleton<StudentRepository>(() => StudentRepositoryImpl(remoteDataSource: getIt()));
  getIt.registerLazySingleton(() => GetAllApplicationsUsecase(studentRepository: getIt()));
  getIt.registerLazySingleton(() => AnswerApplication(studentRepository: getIt()));
  getIt.registerLazySingleton(() => GetAllAnswersUsecase(studentRepository: getIt()));
  getIt.registerLazySingleton(() => AddApplicationUsecase(studentRepository: getIt()));

  getIt.registerLazySingleton(() => StudentBloc( addApplicationUsecase: getIt(), getAllApplicationsUsecase: getIt(), answerApplicationUsecase: getIt(), getAllAnswersUsecase: getIt()));

}