import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:survey_kit/survey_kit.dart';

import '../model/QuestionModel.dart';
import '../model/quizModel.dart';

class AdminQuestionController extends GetxController {
  static AdminQuestionController get to => Get.find();

  Rx<String> selectedMonth = ''.obs;

  CollectionReference<Map<String, dynamic>> product =
      FirebaseFirestore.instance.collection('question');
  CollectionReference<Map<String, dynamic>> ans =
      FirebaseFirestore.instance.collection('answer');

  var questionItemCount = 0.obs;
  Rx<List<QuizModel>> questionList = Rx<List<QuizModel>>([]);


  //오른쪽 부분
  Rx<String> questionTitle = ''.obs;
  Rx<String> questionSubTitle = ''.obs;

  var nameAnswerListCount = 0.obs;
  Rx<List<RxMap<String, dynamic>>> nameAnswerList = Rx<List<RxMap<String, dynamic>>>([]);

  var itemSize = 0.obs;


  monthClick(String content) async {
    if (content.length == 1) {
      selectedMonth.value = '0$content';
    } else {
      selectedMonth.value = content;
    }
    questionTitle.value = '';
    questionSubTitle.value =  '';
    questionList.value.clear();
    nameAnswerList.value.clear();
    nameAnswerListCount.value = nameAnswerList.value.length;

    itemSize.value = 0;
    //해당 질문의 답 개수 구하기
    await ans
        .doc(getToday().substring(0, 2) + selectedMonth.string)
        .collection('data')
        .get()
        .then((value) => itemSize.value = value.docs.length);

    questionLoad();
  }

  questionClick(int index) async {
    String answer = '';

    nameAnswerList.value.clear();
    nameAnswerListCount.value = nameAnswerList.value.length;
    //답 개수만큼 답변 리스트에 저장
    for(var i = 0 ; i < itemSize.value; i++ ) {
      answer = '';
      await ans
          .doc(getToday().substring(0, 2) + selectedMonth.string)
          .collection('data')
          .get()
          .then((value) =>
          answer = jsonEncode(value.docs[i].data())
      );
      //answers.add(answer);
      List<StepResult> answerJson = SurveyResult.fromJson(json.decode(answer)).results;
      nameAnswerList.value.add(RxMap({
        'name' : answerJson[1].results[0].result,
        'answer': answerJson[index+2].results[0].result,
        'time' : answerJson[index+2].results[0].endDate}));
    }
    nameAnswerList.value.add(RxMap({'name':'','answer':'','time':''}));
    nameAnswerListCount.value = nameAnswerList.value.length;

  }

  questionLoad() async {
    String temp = '';

    await product
        .doc(getToday().substring(0, 2) + selectedMonth.string)
        .get()
        .then((doc) => temp = jsonEncode(doc.data()));
    QuestionModel q = QuestionModel.fromJson(json.decode(temp));

    questionList.value.clear();

    q.steps?.forEach((element) {
      QuizModel loadQuiz = QuizModel(
          questionTitle: element.title,
          questionSub: element.text,
          questionHint: element.answerFormat?.getHint());
      questionList.value.add(loadQuiz);
    });
    questionList.value.removeAt(0);
    questionList.value.removeAt(0);
    questionList.value.removeLast();

    questionItemCount.value = questionList.value.length;
  }

  String getToday() {
    DateTime now = DateTime.now();
    DateFormat formatter = DateFormat('yyMM');
    String strToday = formatter.format(now);
    return strToday;
  }
}
