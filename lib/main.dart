import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:registration_system/features/authentucation/presentation/bloc/authentication_bloc.dart';
import 'package:registration_system/features/authentucation/presentation/pages/login_page.dart';
import 'package:registration_system/features/applications/presentation/bloc/application_bloc.dart';
import 'package:registration_system/service_locator.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  setUp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    var authenticationBloc = getIt<AuthenticationBloc>();
    var applicationBloc = getIt<ApplicationBloc>();

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => authenticationBloc),
        BlocProvider(create: (context) => applicationBloc),
      ],
      child: MaterialApp(
        title: 'Registration System',
        home: LoginPage(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
