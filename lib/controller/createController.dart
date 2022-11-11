import 'dart:convert';

import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../model/quizModel.dart';
import '../model/QuestionModel.dart';

class CreateController extends GetxController {
  static CreateController get to => Get.find();
  Rx<List<QuizModel>> quizList = Rx<List<QuizModel>>([]);

  TextEditingController questionTitleTextEditingController =
  TextEditingController();
  TextEditingController questionSubTextEditingController =
  TextEditingController();
  TextEditingController questionHintTextEditingController =
  TextEditingController();

  //CollectionReference<Map<String, dynamic>> product = FirebaseFirestore.instance.collection('question').doc('2201').collection('student');
  CollectionReference<Map<String, dynamic>> product =
  FirebaseFirestore.instance.collection('question');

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

  addQuiz(String questionTitle, String questionSub, String questionHint) {
    quizModel = QuizModel(
        questionTitle: questionTitle,
        questionSub: questionSub,
        questionHint: questionHint);
    quizList.value.add(quizModel);
    itemCount.value = quizList.value.length;
    //questionTitleTextEditingController.clear();
    questionSubTextEditingController.clear();
    questionHintTextEditingController.clear();
  }

  removeQuiz(int index) {
    quizList.value.removeAt(index);
    itemCount.value = quizList.value.length;
  }

  submit() async {
    List<Steps> steps = [];
    List<Rules> rules = [];
    int quizNum = 2;
    Steps intro = Steps(
        stepIdentifier: StepIdentifier(id: '1'),
        type: 'intro',
        title: '이번 달을 되돌아보며, 다음 문장을 완성해보세요.',
        text: '이름을 정확히 입력해 주세요!',
        buttonText: '시작!');
    steps.add(intro);
    quizList.value.forEach((item) =>
        steps.add(Steps(
            type: "question",
            stepIdentifier: StepIdentifier(id: (quizNum++).toString()),
            title: item.questionTitle,
            text: item.questionSub,
            buttonText: null,
            answerFormat: AnswerFormat(
                type: "text",
                maxLines: 100,
                validationRegEx: "^(?!\\s*\\\$).+",
                hint: item.questionHint))));
    Steps outro = Steps(
        stepIdentifier: StepIdentifier(id: quizNum.toString()),
        type: 'completion',
        title: '한 달 동안 수고했어요!.',
        text: '완료버튼 눌러주세요!',
        buttonText: '완료!');
    steps.add(outro);

    QuestionModel qm =
    QuestionModel(id: "123", type: "navigable", rules: rules, steps: steps);
    String as = jsonEncode(qm.toJson());
    print(qm.toJson());
    await product.doc('2210').set(qm.toJson());
    // //읽어오기
    await product.get().then(
          (res) =>
          res.docs.forEach((element) {
            print(jsonEncode(element.data()));
          }),
      onError: (e) => print("Error completing: $e"),
    );

    Get.back();
  }

  void questionLoad() async {
    await product.get().then((res) =>
        res.docs.forEach((element) {
          debugPrint(element.id);
        }));
  }

  void showPopup(context, index) {
    TextEditingController questionTitleTextEditingDialogController =
    TextEditingController(text: quizList.value[index].questionTitle);
    TextEditingController questionSubTextEditingDialogController =
    TextEditingController(text: quizList.value[index].questionSub);
    TextEditingController questionHintTextEditingDialogController =
    TextEditingController(text: quizList.value[index].questionHint);

    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          child: Container(
            width: MediaQuery
                .of(context)
                .size
                .width * 0.6,
            height: 560,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.white,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(
                  height: 50,
                ),
                Padding(
                    padding: const EdgeInsets.fromLTRB(40, 30, 70, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '수정하기',
                          style: TextStyle(
                              fontSize: 35,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey),
                        ),
                        const SizedBox(
                          height: 50,
                        ),
                        TextField(
                          controller: questionTitleTextEditingDialogController,
                        ),
                        TextField(
                          controller: questionSubTextEditingDialogController,
                        ),
                        TextField(
                          controller: questionHintTextEditingDialogController,
                        ),
                      ],
                    )),
                const SizedBox(
                  height: 50,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    ElevatedButton.icon(
                      onPressed: () {
                        //quizList.value.removeAt(index);
                        removeQuiz(index);
                        quizList.value.insert(
                            index,
                            QuizModel(
                              questionTitle:
                              questionTitleTextEditingDialogController.text,
                              questionSub:
                              questionSubTextEditingDialogController.text,
                              questionHint:
                              questionHintTextEditingDialogController.text,
                            ));
                        itemCount.value = quizList.value.length;
                        //Navigator.pop(context,true);
                        Get.back();
                      },
                      icon: const Icon(Icons.mode),
                      label: const Text('수정'),
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    ElevatedButton.icon(
                      onPressed: () {
                        Get.back();
                      },
                      icon: const Icon(Icons.close),
                      label: const Text('close'),
                    ),
                    const SizedBox(
                      width: 100,
                    )
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
