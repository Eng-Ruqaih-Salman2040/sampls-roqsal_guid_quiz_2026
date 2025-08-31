import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:quizapp/bloc/auth/auth_bloc.dart';
// import 'package:quizapp/data/repositories/auth_repository.dart';
// import 'package:quizapp/presentation/auth/sign_in_screen.dart';
// import 'package:quizapp/presentation/dashboard/dashboard_screen.dart';
import 'package:roqsal_guid_quiz_2026/3_quiz_App/bloc/auth/auth_bloc.dart';
import 'package:roqsal_guid_quiz_2026/3_quiz_App/data/repositories/auth_repository.dart';
import 'package:roqsal_guid_quiz_2026/3_quiz_App/presentation/auth/sign_in_screen.dart';
import 'package:roqsal_guid_quiz_2026/3_quiz_App/presentation/auth/sign_up_screen.dart';
import 'package:roqsal_guid_quiz_2026/3_quiz_App/presentation/dashboard/dashboard_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(Main3_MyApp());
}

class Main3_MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (context) => AuthRepository(),
      child: BlocProvider(
        create: (context) => AuthBloc(
          authRepository: context.read<AuthRepository>(),
        )..add(AppStarted()),
        child: MaterialApp(
          title: 'Quiz App',
          theme: ThemeData(
            primarySwatch: Colors.blue,
            visualDensity: VisualDensity.adaptivePlatformDensity,
          ),
          home: BlocBuilder<AuthBloc, AuthState>(
            builder: (context, state) {
              if (state is Authenticated) {
                return DashboardScreen(user: state.user);
              } else if (state is Unauthenticated) {
                return SignInScreen();
              }
              return Scaffold(body: Center(child: CircularProgressIndicator()));
            },
          ),
          routes: {
            '/signup': (context) => SignUpScreen(),
          },
        ),
      ),
    );
  }
}