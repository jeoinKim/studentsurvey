import 'package:get/get.dart';
import 'package:flutter/material.dart';

import '../model/quizModel.dart';

class CreateController extends GetxController {
  static CreateController get to => Get.find();
  Rx<List<QuizModel>> quizList = Rx<List<QuizModel>>([]);

  TextEditingController numTextEditingController = TextEditingController();
  TextEditingController questionTitleTextEditingController = TextEditingController();
  TextEditingController questionSubTextEditingController = TextEditingController();
  TextEditingController questionHintTextEditingController = TextEditingController();

  late QuizModel quizModel;
  var itemCount = 0.obs;

  @override
  void onInit() {
    super.onInit();
  }
  @override
  void onReady() {
    super.onReady();
  }
  @override
  void onClose() {
    super.onClose();
  }

  addQuiz(String num, String questionTitle, String questionSub, String questionHint) {
    quizModel = QuizModel(num: num, questionTitle: questionTitle, questionSub: questionSub, questionHint: questionHint);
    quizList.value.add(quizModel);
    itemCount.value = quizList.value.length;
    //numTextEditingController.clear();
    //questionTitleTextEditingController.clear();
    questionSubTextEditingController.clear();
    questionHintTextEditingController.clear();
  }

  removeQuiz(int index) {
    quizList.value.removeAt(index);
    itemCount.value = quizList.value.length;
  }


  void test() {
    print('tesertestsetse');
  }


}
