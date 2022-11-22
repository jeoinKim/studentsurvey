import 'package:flutter/material.dart';
import 'package:studentsurvey/controller/adminQuestionController.dart';
import 'package:studentsurvey/util/my_box.dart';
import 'package:studentsurvey/util/my_tile.dart';
import '../constants.dart';
import 'package:get/get.dart';

import '../util/adminQuestionBox.dart';
import '../util/monthAnswer.dart';

class AdminQuestionView extends StatelessWidget {
  AdminQuestionView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: defaultBackgroundColor,
      appBar: myAppBar,
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            Expanded(
              flex: 3,
              child: Column(
                children: [
                  AspectRatio(
                    aspectRatio: 12 / 2,
                    child: GridView.builder(
                      itemCount: 12,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 6,
                        childAspectRatio: 2,
                      ),
                      itemBuilder: (context, index) {
                        return MyBox(content: (index + 1).toString());
                      },
                    ),
                  ),
                  SizedBox(
                    height: 8,
                  ),
                  Expanded(
                      flex: 2,
                      child: Obx(
                        () => ListView.builder(
                          itemCount: Get.find<AdminQuestionController>()
                              .questionItemCount
                              .value,
                          itemBuilder: (context, index) {
                            return MonthAnswer(
                              index: index,
                            );
                          },
                        ),
                      )),
                ],
              ),
            ),
            // second half of page
            Expanded(
              flex: 7,
              child: Obx(
                () => Column(
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: Colors.grey[200],
                          ),
                          child: Row(
                            children: [
                              SizedBox(
                                width: 50,
                              ),
                              Text(
                                Get.find<AdminQuestionController>()
                                    .questionTitle
                                    .toString(),
                                style: TextStyle(
                                  fontSize: 16,
                                  color: titleColor,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                Get.find<AdminQuestionController>()
                                    .questionSubTitle
                                    .value,
                                style:
                                    TextStyle(fontSize: 16, color: titleColor),
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 8,
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: Colors.grey[200],
                          ),
                          child: ListView.separated(
                            itemCount: Get.find<AdminQuestionController>()
                                .nameAnswerListCount
                                .value,
                            itemBuilder: (context, index) {
                              return AdminQuestionBox(
                                index: index,
                              );
                            },
                            separatorBuilder:
                                (BuildContext context, int index) {
                              return Divider(
                                thickness: 1,
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
