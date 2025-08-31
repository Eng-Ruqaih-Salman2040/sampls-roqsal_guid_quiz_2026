import 'package:flutter/services.dart';
//import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:roqsal_guid_quiz_2026/10_quiz_App/auth/login.dart';
import 'package:roqsal_guid_quiz_2026/1_quiz_App/main_1.dart';



import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:roqsal_guid_quiz_2026/2_quiz_App/main_11.dart';
import 'package:roqsal_guid_quiz_2026/3_quiz_App/main_3.dart';
import 'package:roqsal_guid_quiz_2026/9_quiz_App/main_9.dart';

import 'firebase_options.dart';

//----------------------------------
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '8_dev_quiz_master_roq/core/core.dart';
import 'package:get_it/get_it.dart';
import 'package:provider/provider.dart';

import '6_Dart_Quiz_routs_roq/Main_6_Dart_Quiz.dart';
import '7_Dart_Quize_UIroutes_roq/main_7_dartQuiz.dart';
import '5_code-quizzy-master_roq/app.dart';
import '5_code-quizzy-master_roq/config/constants/palette.dart';
import '5_code-quizzy-master_roq/domain/repositories/quiz_repository.dart';
import '5_code-quizzy-master_roq/domain/repositories/score_store_repository.dart';
import '5_code-quizzy-master_roq/domain/repositories/server_repository.dart';
import '5_code-quizzy-master_roq/domain/repositories/shared_preferences_store.dart';
import '5_code-quizzy-master_roq/domain/services/get_it/index.dart';
import '5_code-quizzy-master_roq/domain/services/navigation/index.dart';
import '5_code-quizzy-master_roq/logic/cubit/counter_cubit.dart';
import '5_code-quizzy-master_roq/main_code_quizzy_master_roq.dart';



Future<void> main() async {

  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
  print("====================================\n\nInitializing Firebase...\n\n====================================\n\n");
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    print("====================================\n\nFirebase initialized successfully\n\n====================================\n\n");
  } catch (e) {
    print("====================================\n\nFirebase initialization failed: $e \n\n====================================\n\n");
  }
  // await SystemChrome.setPreferredOrientations([
  //   DeviceOrientation.portraitUp,
  //   DeviceOrientation.portraitDown,
  // ]);
  //runApp(const MyApp());


  //runApp(Main2_MyApp());
  //runApp(Main3_MyApp());
  //----------------------------------------- 5_Quiz App ---------------------------------
  //////////////////////////////// Sample 5 :  Code_Quizzy_Master_Roq

  /*WidgetsFlutterBinding.ensureInitialized();
  GetIt getIt = GetIt.instance;
  setupLocator(getIt);

  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: AppPalette.transparentColor,
  ));
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual,
      overlays: [SystemUiOverlay.top]);
  SystemChrome.setPreferredOrientations(
      [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]).then((_) {
    runApp(
      MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => getIt.get<CounterCubit>(),
          ),
        ],
        child: MultiProvider(
          providers: [
            Provider(create: (_) => getIt.get<NavigationService>()),
            Provider(create: (_) => getIt.get<ServerRepository>()),
            Provider(create: (_) => getIt.get<SharedPreferencesStore>()),
            ChangeNotifierProvider(create: (_) => getIt.get<QuizRepository>()),
            Provider(create: (_) => getIt.get<ScoreStoreRepository>()),
          ],
          child: const Main5_Code_Quizzy(),
        ),
      ),
    );
  });*/
    //------------------------------------------- 6_7 Quiz Apps ---------------------------------
  //runApp(Main6_DartQuize_Roq());
  //runApp(Main7_Dart_QuizUI_Roq());
  //------------------------------------------- 8 Quiz Apps ---------------------------------
  //runApp(Main8_AppWidget());

   //------------------------------------ 9 Quiz Apps ---------------------------------
  //runApp(Main9_QuizApp());

  //------------------------------------- 10 Quiz App ---------------------------------
 /* WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await FirebaseAppCheck.instance.activate();
  runApp(
    const ProviderScope(
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: LoginScreen(),
      ),
    ),
  );
*/
  //---------------------------------- 11 Quiz App ------------------------------------
  //-------------------------------- 11_QuizApp Call--------------------------------
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations(
      [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);
  runApp(const MyApp());




}

/*class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (context) => AuthRepository(),
      child: BlocProvider(
        create: (context) => AuthBloc(
          authRepository: RepositoryProvider.of<AuthRepository>(context),
        ),
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            primarySwatch: Colors.green,
          ),
          home: StreamBuilder<User?>(
            // we will user userChanges() instead to authStateChanges() to rebuild drawer with latest profile image
              stream: FirebaseAuth.instance.userChanges(),
              builder: (context, snapshot) {
                // If the snapshot has user data, then they're already signed in.
                if (snapshot.hasData) {
                  return Dashboard(snapshot.data!);
                }
                // Otherwise, they're not signed in
                return SignIn();
              }),
        ),
      ),
    );
  }
}*/
