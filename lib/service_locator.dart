import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:get_it/get_it.dart';
import 'package:registration_system/features/applications/data/data_sources/application_remote_data_source.dart';
import 'package:registration_system/features/applications/data/repositories/application_repository_impl.dart';
import 'package:registration_system/features/applications/domain/repositories/application_repository.dart';
import 'package:registration_system/features/applications/domain/usecases/create_application_usecase.dart';
import 'package:registration_system/features/applications/domain/usecases/delete_application_usecase.dart';
import 'package:registration_system/features/applications/domain/usecases/get_all_application_usecase.dart';
import 'package:registration_system/features/applications/domain/usecases/get_application_by_id_usecase.dart';
import 'package:registration_system/features/applications/domain/usecases/get_submissions_for_application_usecase.dart';
import 'package:registration_system/features/applications/domain/usecases/submit_to_application_usecase.dart';
import 'package:registration_system/features/applications/domain/usecases/update_application_usecase.dart';
import 'package:registration_system/features/applications/presentation/bloc/application_bloc.dart';
import 'package:registration_system/features/authentucation/data/data_source/authentication_remote_data_source.dart';
import 'package:registration_system/features/authentucation/data/repositories/authentication_repository_impl.dart';
import 'package:registration_system/features/authentucation/domain/repositories/authentication_repository.dart';
import 'package:registration_system/features/authentucation/domain/usecases/login_usecase.dart';
import 'package:registration_system/features/authentucation/domain/usecases/logout_usecase.dart';
import 'package:registration_system/features/authentucation/domain/usecases/register_usecase.dart';
import 'package:registration_system/features/authentucation/presentation/bloc/authentication_bloc.dart';

final getIt = GetIt.instance;

Future<void> setUp() async {
  // Register FirebaseAuth as a singleton
  getIt.registerLazySingleton<fb.FirebaseAuth>(() => fb.FirebaseAuth.instance);
  getIt.registerLazySingleton<FirebaseFirestore>(
    () => FirebaseFirestore.instance,
  );

  // Register AuthenticationRemoteDataSource
  getIt.registerLazySingleton<AuthenticationRemoteDataSource>(
    () => AuthenticationRemoteDataSourceImpl(
      firebaseAuth: getIt(),
      firestore: getIt(),
    ),
  );
  getIt.registerLazySingleton<AuthenticationRepository>(
    () => AuthenticationRepositoryImpl(authenticationRemoteDataSource: getIt()),
  );
  getIt.registerLazySingleton(
    () => LoginUsecase(authenticationRepository: getIt()),
  );
  getIt.registerLazySingleton(
    () => RegisterUsecase(authenticationRepository: getIt()),
  );
  getIt.registerLazySingleton(
    () => LogoutUsecase(authenticationRepository: getIt()),
  );

  getIt.registerLazySingleton(
    () => AuthenticationBloc(
      loginUsecase: getIt(),
      logoutUsecase: getIt(),
      registerUsecase: getIt(),
    ),
  );

  getIt.registerLazySingleton<ApplicationRemoteDataSource>(
    () => ApplicationRemoteDataSourceImpl(firestore: getIt()),
  );

  getIt.registerLazySingleton<ApplicationRepository>(
    () => ApplicationRepositoryImpl(applicationRemoteDataSource: getIt()),
  );
  getIt.registerLazySingleton(
    () => CreateApplicationUsecase(applicationRepository: getIt()),
  );
  getIt.registerLazySingleton(
    () => DeleteApplicationUsecase(applicationRepository: getIt()),
  );
  getIt.registerLazySingleton(
    () => GetAllApplicationUsecase(applicationRepository: getIt()),
  );
  getIt.registerLazySingleton(
    () => GetApplicationByIdUsecase(applicationRepository: getIt()),
  );
  getIt.registerLazySingleton(
    () => GetSubmissionsForApplicationUsecase(applicationRepository: getIt()),
  );
  getIt.registerLazySingleton(
    () => SubmitToApplicationUsecase(applicationRepository: getIt()),
  );
  getIt.registerLazySingleton(
    () => UpdateApplicationUsecase(applicationRepository: getIt()),
  );

  getIt.registerLazySingleton(
    () => ApplicationBloc(
      createApplicationUsecase: getIt(),
      deleteApplicationUsecase: getIt(),
      getAllApplicationUsecase: getIt(),
      getApplicationByIdUsecase: getIt(),
      getSubmissionsForApplicationUsecase: getIt(),
      submitToApplicationUsecase: getIt(),
      updateApplicationUsecase: getIt(),
    ),
  );
}
