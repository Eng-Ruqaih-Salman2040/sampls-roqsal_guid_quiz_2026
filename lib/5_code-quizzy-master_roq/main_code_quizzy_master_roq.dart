import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:provider/provider.dart';

import 'domain/repositories/quiz_repository.dart';
import 'domain/repositories/score_store_repository.dart';
import 'logic/cubit/counter_cubit.dart';
import 'app.dart';
import 'config/constants/palette.dart';
import 'domain/repositories/server_repository.dart';
import 'domain/repositories/shared_preferences_store.dart';
import 'domain/services/get_it/index.dart';
import 'domain/services/navigation/index.dart';

class Main_Code_Quizzy_Master_Roq extends StatefulWidget {
  const Main_Code_Quizzy_Master_Roq({Key? key}) : super(key: key);

  @override
  State<Main_Code_Quizzy_Master_Roq> createState() => _Main_Code_Quizzy_Master_RoqState();
}

class _Main_Code_Quizzy_Master_RoqState extends State<Main_Code_Quizzy_Master_Roq> {
  Future<void> MainCodeQuizzy_roqFun() async {
    WidgetsFlutterBinding.ensureInitialized();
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
  });
  }
  @override
  void initState() {
    MainCodeQuizzy_roqFun();
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }

}


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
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
  });
}
