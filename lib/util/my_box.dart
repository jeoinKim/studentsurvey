import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:studentsurvey/controller/adminQuestionController.dart';
import 'package:studentsurvey/controller/adminStudentController.dart';

import '../constants.dart';

class MyBox extends StatelessWidget {
  MyBox({super.key, this.content, required this.page});

  final String? content;
  final page;  //학생별 true 문제별 false

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {
          if (page){
            Get.find<AdminStudentController>().monthClick(content!);
          }else{
            Get.find<AdminQuestionController>().monthClick(content!);
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(2),
          child: Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: greenColor,
            ),
              child: Text(content! + '월',
                style: const TextStyle(
                  fontSize: 20,
                  color: Colors.white
                ),
              ),
          ),
        ),
      ),
    );
  }
}