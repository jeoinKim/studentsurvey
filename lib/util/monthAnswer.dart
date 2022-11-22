import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:studentsurvey/constants.dart';
import 'package:studentsurvey/controller/adminQuestionController.dart';
import '../controller/adminStudentController.dart';

class MonthAnswer extends StatelessWidget {
  MonthAnswer({Key? key, this.index, required this.page}) : super(key: key);
  final int? index;
  final page; //학생별 true 문제별 false

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: page ? SystemMouseCursors.basic : SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {
          if (!page) {
            Get.find<AdminQuestionController>().questionTitle.value =
                Get.find<AdminQuestionController>()
                    .questionList
                    .value[index!]
                    .questionTitle
                    .toString() + ' - ';
            Get.find<AdminQuestionController>().questionSubTitle.value =
                Get.find<AdminQuestionController>().questionList.value[index!].questionSub.toString();

            Get.find<AdminQuestionController>().questionClick(index!);
          }
        },
        child: Padding(
          padding: const EdgeInsets.fromLTRB(4, 0, 8, 4),
          child: Container(
            height: page ? 150 : 110,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: Colors.grey[200],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                Row(
                  children: [
                    SizedBox(
                      width: page ? 50 : 30,
                    ),
                    Text(
                      (index! + 1).toString(),
                      style: TextStyle(
                          fontSize: page ? 20 : 13, color: titleColor,),
                    ),
                    SizedBox(
                      width: page ? 50 : 30,
                    ),
                  ],
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: page ? 0 : 17,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            page
                                ? Get.find<AdminStudentController>()
                                    .questionList
                                    .value[index!]
                                    .questionTitle
                                    .toString()
                                : Get.find<AdminQuestionController>()
                                    .questionList
                                    .value[index!]
                                    .questionTitle
                                    .toString(),
                            style: TextStyle(
                              fontSize: page ? 23 : 13,
                              color: titleColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            page
                                ? '${Get.find<AdminStudentController>().writeDate(Get.find<AdminStudentController>().answerList.value[index!].results[0].endDate.toString())}     '
                                : '',
                            style: const TextStyle(
                                fontSize: 13, color: Colors.grey),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(
                            height: 10,
                          ),
                          Text(
                            page
                                ? 'Q. ${Get.find<AdminStudentController>().questionList.value[index!].questionSub}'
                                : 'Q. ${Get.find<AdminQuestionController>().questionList.value[index!].questionSub}',
                            style: TextStyle(
                                fontSize: page ? 18 : 13, color: titleColor),
                          ),
                          const SizedBox(
                            height: 15,
                          ),
                          page
                              ? Text(
                                  'A. ' +
                                      Get.find<AdminStudentController>()
                                          .answerList
                                          .value[index!]
                                          .results[0]
                                          .result,
                                  style:
                                      TextStyle(fontSize: 18, color: buttonBc),
                                )
                              : const SizedBox()
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
