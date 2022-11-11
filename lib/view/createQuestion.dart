import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:studentsurvey/constants.dart';
import 'package:studentsurvey/controller/createController.dart';

class CreateQuestion extends StatelessWidget {
  const CreateQuestion({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: defaultBackgroundColor,
      appBar: myCreateAppBar,
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 2,
              child: Column(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: Colors.grey[200],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(10,0,0,0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: EdgeInsets.all(20),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: const [
                                    Text(
                                        '설문 작성 페이지',
                                      style: TextStyle(
                                          fontSize: 40,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.grey,
                                      ),
                                    ),
                                    SizedBox(
                                      height: 5,
                                    ),
                                    Text(' 1. 첫번째 칸은 큰 제목입니다.',
                                      style: TextStyle(
                                        fontSize: 25,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.grey,
                                      ),
                                    ),
                                    Text('  ex) 8월 한 달 동안 나의 학교생활 스스로 돌아보기 (이유 쓰기)'),
                                    Text(' 2. 두번째 칸은 작은 제목입니다.',
                                      style: TextStyle(
                                        fontSize: 25,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.grey,
                                      ),),
                                    Text('  ex) 공부를 열심히 했습니다. '),
                                    Text(' 3. 세번째 칸은 답에 대한 예상 답안 입니다.',
                                      style: TextStyle(
                                        fontSize: 25,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.grey,
                                      ),),
                                    Text('  ex) (수업 시간 바른 자세로 집중해서 공부하고, 스스로 숙제를 잘했습니다.)')
                                  ],
                                ),
                              ),
                              const SizedBox(
                                height: 40,
                              ),
                              Column(
                                children: [
                                  TextField(
                                    controller: Get.find<CreateController>()
                                        .questionTitleTextEditingController,
                                    decoration: const InputDecoration(
                                      hintText: "8월 한 달 동안 나의 학교생활 스스로 돌아보기(이유쓰기)",
                                      labelText: "여기에 메인질문을 입력해주세요.",
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.all(
                                          Radius.circular(8),
                                        ),
                                      ),
                                      isDense: true,
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  TextField(
                                    controller: Get.find<CreateController>()
                                        .questionSubTextEditingController,
                                    decoration: const InputDecoration(
                                      hintText: "공부를 열심히 하였나요?",
                                      labelText: "여기에 서브제목을 입력해주세요.",
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.all(
                                          Radius.circular(8),
                                        ),
                                      ),
                                      isDense: true,
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  TextField(
                                    controller: Get.find<CreateController>()
                                        .questionHintTextEditingController,
                                    decoration: const InputDecoration(
                                      hintText:
                                      "수업 시간 바른 자세로 집중해서 공부하고, 스스로 숙제를 잘했습니다.",
                                      labelText: "여기에 예시를 입력해주세요.",
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.all(
                                          Radius.circular(8),
                                        ),
                                      ),
                                      isDense: true,
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 30,
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  ElevatedButton(
                                    onPressed: () {
                                      Get.find<CreateController>().addQuiz(
                                          Get.find<CreateController>()
                                              .questionTitleTextEditingController
                                              .text,
                                          Get.find<CreateController>()
                                              .questionSubTextEditingController
                                              .text,
                                          Get.find<CreateController>()
                                              .questionHintTextEditingController
                                              .text);
                                    },
                                    child: Text('추가',
                                        style: TextStyle(
                                          fontSize: 15,
                                          color: Colors.white,
                                        )
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // second half of page
            Expanded(
              flex: 2,
              child: Column(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: Colors.grey[200],
                        ),
                        child: Obx(() => ListView.separated(
                              itemCount:
                                  Get.find<CreateController>().itemCount.value,
                              itemBuilder: ((context, index) {
                                return ListTile(
                                  title: Text((index + 1).toString() +
                                      '. ' +
                                      Get.find<CreateController>()
                                          .quizList
                                          .value[index]
                                          .questionTitle!),
                                  subtitle: Text("Sub : " +
                                      Get.find<CreateController>()
                                          .quizList
                                          .value[index]
                                          .questionSub! +
                                      "\nHint : " +
                                      Get.find<CreateController>()
                                          .quizList
                                          .value[index]
                                          .questionHint!),
                                  trailing: GestureDetector(
                                    child: const Icon(
                                      Icons.delete,
                                      color: Colors.red,
                                    ),
                                    onTap: () {
                                      Get.find<CreateController>()
                                          .removeQuiz(index);
                                    },
                                  ),
                                  onTap: () {
                                    Get.find<CreateController>()
                                        .showPopup(context, index);
                                  },
                                );
                              }),
                              separatorBuilder:
                                  (BuildContext context, int index) {
                                return Divider(
                                  thickness: 1,
                                );
                              },
                            )),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
