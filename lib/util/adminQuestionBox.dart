import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:studentsurvey/controller/adminQuestionController.dart';

import '../constants.dart';

class AdminQuestionBox extends StatelessWidget {
  const AdminQuestionBox({Key? key, this.index}) : super(key: key);
  final int? index;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(40,16,16,16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            Get.find<AdminQuestionController>().nameAnswerList.value[index!]
                ['name'],
            style: TextStyle(
              fontSize: 15,
              color: titleColor,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            Get.find<AdminQuestionController>().nameAnswerList.value[index!]
                ['answer'],
            style: TextStyle(
              fontSize: 15,
              color: Colors.blueGrey,
            ),
          ),
          Text(
            Get.find<AdminQuestionController>()
                .nameAnswerList
                .value[index!]['time']
                .toString(),
            style: TextStyle(
              fontSize: 10,
              color: Colors.blueGrey,
            ),
          ),
        ],
      ),
    );
  }
}
