
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:roqsal_guid_quiz_2026/8_dev_quiz_master_roq/home/home_state.dart';
import 'package:roqsal_guid_quiz_2026/8_dev_quiz_master_roq/shared/models/quiz_model.dart';
import 'package:roqsal_guid_quiz_2026/8_dev_quiz_master_roq/shared/models/user_model.dart';

import 'home_repository.dart';

class HomeController {
  final stateNotifier = ValueNotifier<HomeState>(HomeState.empty);
  set state(HomeState state) => stateNotifier.value = state;
  HomeState get state => stateNotifier.value;

  UserModel? user;
  List<QuizModel>? quizzes;

  final repository = HomeRepository();

  // void getUser() async {
  //   // state = HomeState.loading;
  //   // user = await repository.getUser();
  //   // state = HomeState.success;
  //   state = HomeState.loading;
  //   try {
  //     user = await repository.getUser();
  //     quizzes = await repository.getQuizzes();
  //     state = HomeState.success;
  //   } catch (e) {
  //     state = HomeState.error;
  //   }
  // }
  //
  //
  // void getQuizzes() async {
  //   // state = HomeState.loading;
  //   // quizzes = await repository.getQuizzes();
  //   // state = HomeState.success;
  //   state = HomeState.loading;
  //   try {
  //     user = await repository.getUser();
  //     quizzes = await repository.getQuizzes();
  //     state = HomeState.success;
  //   } catch (e) {
  //     state = HomeState.error;
  //   }
  // }


  Future<void> loadData() async {
    state = HomeState.loading;
    try {
      user = await repository.getUser();
      quizzes = await repository.getQuizzes();
      state = HomeState.success;
    } catch (e) {
      state = HomeState.error;
    }
  }




}