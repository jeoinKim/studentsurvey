import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyBox extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(2),
      child: Container(
        child: Text('12월'),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(2),
          color: Colors.grey[400],
        ),
      ),
    );
  }
}