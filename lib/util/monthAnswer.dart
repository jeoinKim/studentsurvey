import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:studentsurvey/constants.dart';
import '../controller/adminStudentController.dart';

class MonthAnswer extends StatelessWidget {
  MonthAnswer({Key? key, this.index}) : super(key: key);
  final int? index;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.fromLTRB(4, 0, 8, 4),
        child: Container(
          height: 150,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: Colors.grey[200],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              Row(
                children: [
                  const SizedBox(
                    width: 50,
                  ),
                  Text(
                    (index! + 1).toString(),
                    style: TextStyle(fontSize: 45, color: titleColor),
                  ),
                  const SizedBox(
                    width: 50,
                  ),
                ],
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          Get.find<AdminStudentController>()
                              .questionList
                              .value[index!]
                              .questionTitle
                              .toString(),
                          style: TextStyle(
                            fontSize: 30,
                            color: titleColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '${Get.find<AdminStudentController>().writeDate(Get.find<AdminStudentController>().answerList.value[index!].results[0].endDate.toString())}     ',
                          style:
                              const TextStyle(fontSize: 13, color: Colors.grey),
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
                          'Q. ${Get.find<AdminStudentController>().questionList.value[index!].questionSub}',
                          style: TextStyle(fontSize: 23, color: titleColor),
                        ),
                        const SizedBox(
                          height: 15,
                        ),
                        Text(
                            'A. ' +
                                Get.find<AdminStudentController>()
                                    .answerList
                                    .value[index!]
                                    .results[0]
                                    .result,
                            style: TextStyle(fontSize: 20, color: buttonBc)),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
