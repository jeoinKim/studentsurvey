import 'package:flutter/material.dart';
import 'package:studentsurvey/util/monthAnswer.dart';
import 'package:studentsurvey/util/my_box.dart';
import 'package:studentsurvey/util/my_tile.dart';
import '../constants.dart';
import 'package:get/get.dart';

import '../controller/adminStudentController.dart';

class AdminStudentView extends StatelessWidget {
  AdminStudentView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: defaultBackgroundColor,
      appBar: myAppBar,
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Expanded(
              child: AspectRatio(
                aspectRatio: 12,
                child: GridView.builder(
                  itemCount: 12,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 12,
                  ),
                  itemBuilder: (context, index) {
                    return MyBox(content: (index + 1).toString());
                  },
                ),
              ),
            ),
            // list of stuff
            Expanded(
              flex: 5,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Obx(() => ListView.builder(
                            itemCount: Get.find<AdminStudentController>()
                                .nameItemCount
                                .value,
                            itemBuilder: (context, index) {
                              return MyTile(
                                  content: Get.find<AdminStudentController>()
                                      .names
                                      .value[index]);
                            },
                          )),
                    ),
                    Expanded(
                      flex: 8,
                      child: Obx(
                        () => ListView.builder(
                          itemCount: Get.find<AdminStudentController>()
                              .answerItemCount
                              .value,
                          itemBuilder: (context, index) {
                            return MonthAnswer(index: index);
                          },
                        ),
                      ),
                    ),
                    // Expanded(
                    //   flex: 9,
                    //   child: Container(
                    //     child: Obx(() => ListView.builder(
                    //       itemCount: 1,
                    //       itemBuilder: (context, index) {
                    //         return MonthAnswer();
                    //       },
                    //     )),
                    //     decoration: BoxDecoration(
                    //       borderRadius: BorderRadius.circular(8),
                    //       color: Colors.grey[200],
                    //     ),
                    //   ),
                    // ),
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
