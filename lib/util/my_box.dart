import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:studentsurvey/controller/adminStudentController.dart';

import '../constants.dart';

class MyBox extends StatelessWidget {
  const MyBox({super.key, this.content});

  final String? content;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {
          Get.find<AdminStudentController>().monthClick(content!);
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
                  fontSize: 25,
                  color: Colors.white
                ),
              ),
          ),
        ),
      ),
    );
  }
}