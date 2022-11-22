import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:studentsurvey/controller/adminQuestionController.dart';
import '../constants.dart';
import '../controller/adminStudentController.dart';

class MyTile extends StatelessWidget {
  MyTile({Key? key, this.content, required this.page}) : super(key: key);
  final String? content;
  final page;  //학생별 true 문제별 false

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {
          if(page) {
            Get.find<AdminStudentController>().nameClick(content!);
          }else{
          }
        },
        child: Padding(
          padding: const EdgeInsets.fromLTRB(4, 0, 8, 4),
          child: Container(
            alignment: Alignment.center,
            child: Text(
              content!,
              style: TextStyle(fontSize: 25, color: titleColor,
              fontWeight: FontWeight.bold),
            ),
            height: 50,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: yellowColor),
          ),
        ),
      ),
    );
  }
}
