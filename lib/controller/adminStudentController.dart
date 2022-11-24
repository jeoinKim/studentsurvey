import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:survey_kit/survey_kit.dart';
import 'dart:convert';
import 'package:intl/intl.dart';

import '../model/QuestionModel.dart';
import '../model/StepResultsModel.dart';
import '../model/quizModel.dart';

class AdminStudentController extends GetxController {
  static AdminStudentController get to => Get.find();

  Rx<List<String>> names = Rx<List<String>>([]);
  Rx<String> selectedMonth = ''.obs;

  Rx<List<QuizModel>> questionList = Rx<List<QuizModel>>([]);
  Rx<List<RxMap<String, dynamic>>> answerList = Rx<List<RxMap<String, dynamic>>>([]);

  Rx<String> selectedName = ''.obs;

  CollectionReference<Map<String, dynamic>> product =
      FirebaseFirestore.instance.collection('question');
  CollectionReference<Map<String, dynamic>> ans =
      FirebaseFirestore.instance.collection('answer');

  var nameItemCount = 0.obs;
  var questionItemCount = 0.obs;
  var answerItemCount = 0.obs;

  monthClick(String content) async {
    if (content.length == 1) {
      selectedMonth.value = '0$content';
    } else {
      selectedMonth.value = content;
    }
    names.value.clear();

    int clicked = 0;
    await ans
        .doc(getToday().substring(0, 2) + selectedMonth.string)
        .collection('data')
        .get()
        .then((value) => value.docs.forEach((element) {
              names.value.add(element.id);
              clicked++;
            }));

    if (clicked == 0) {
      names.value.clear();
      nameItemCount.value = 0;

      answerList.value.clear();
      answerItemCount.value = 0;
    } else {
      nameItemCount.value = names.value.length;
    }

    questionLoad();
  }

  nameClick(String content) async {
    answerList.value.clear();
    answerItemCount.value = answerList.value.length;

    String answer = '';
    await ans
        .doc(getToday().substring(0, 2) + selectedMonth.string)
        .collection('data')
        .doc(content)
        .get()
        .then((value) => answer = jsonEncode(value.data()));

    StepResultsModel answerJson = StepResultsModel.fromJson(jsonDecode(answer));

    answerJson.resultsModel!.forEach((element) {
        answerList.value.add(RxMap({'answer': element.results![0].result, 'time': element.results![0].endDate}));
    });

    answerList.value.removeAt(0);
    answerList.value.removeAt(0);
    answerList.value.removeLast();

    answerItemCount.value = answerList.value.length;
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

  Future<Task> getJsonTask() async {
    // final taskJson = await rootBundle.loadString('example_json.json');
    // final taskMap = json.decode(taskJson);
    String temp = '';
    // //읽어오기
    await product
        .doc(getToday())
        .get()
        .then((doc) => temp = jsonEncode(doc.data()));

    //QuestionModel q = QuestionModel.fromJson(json.decode(temp));
    //String as = jsonEncode(q.toJson());

    //print(q.toJson());
    //print(jsonEncode(q.toJson()));
    return Task.fromJson(json.decode(temp));
  }

  String getToday() {
    DateTime now = DateTime.now();
    DateFormat formatter = DateFormat('yyMM');
    String strToday = formatter.format(now);
    return strToday;
  }

  String writeDate(String date) {
    DateTime d = DateTime.parse(date);
    DateFormat formatter = DateFormat('yyyy-MM-dd hh:mm');
    String endday = formatter.format(d);
    return endday;
  }
}
