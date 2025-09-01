import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:registration_system/features/authentucation/presentation/bloc/authentication_bloc.dart';
import 'package:registration_system/features/authentucation/presentation/pages/login_page.dart';
import 'package:registration_system/features/authentucation/presentation/pages/sign_up_page.dart';
import 'package:registration_system/features/student/presentation/bloc/student_bloc.dart';
import 'package:registration_system/features/student/presentation/pages/add_applications_page.dart';
import 'package:registration_system/features/student/presentation/pages/answer_list_page.dart';
import 'package:registration_system/features/student/presentation/pages/applications_list_page.dart';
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
    var studentBloc = getIt<StudentBloc>();

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => authenticationBloc),
        BlocProvider(create: (context) => studentBloc),
      ],
      child: MaterialApp(
        title: 'Registration System',
      initialRoute: '/login',
      routes: {
        '/login': (context) => LoginPage(),
        '/applicationlist': (context) => ApplicationsListPage(),
        
          '/addapplication': (context) => AddApplicationPage(),
        '/signup': (context) => SignUpPage(),
        '/answerslist': (context) => AnswersListPage(),
      },
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
