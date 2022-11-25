import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CompleteView extends StatelessWidget {
  CompleteView({super.key});
  bool overlap = Get.arguments;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Image.asset(
            overlap ? 'star.png' : 'fail.png',
            scale: 0.5,
          ),
          Text(
            overlap ? '수고했어요. \n작성 완료하였습니다.' : '이미 작성했습니다.',
            style: const TextStyle(
              color: Colors.redAccent,
            ),
            textAlign: TextAlign.center,
          ),

        ],
      ),
    );
  }
}
