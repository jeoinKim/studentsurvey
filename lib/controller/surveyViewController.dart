import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:studentsurvey/model/QuestionModel.dart';
import 'package:survey_kit/survey_kit.dart';


class SurveyViewController extends GetxController{
  static SurveyViewController get to => Get.find();

  CollectionReference<Map<String, dynamic>> product = FirebaseFirestore.instance.collection('question');
  //DocumentReference product = FirebaseFirestore.instance.collection('question').doc('2210');


  Future<Task> getJsonTask() async {
    // final taskJson = await rootBundle.loadString('example_json.json');
    // final taskMap = json.decode(taskJson);
    String temp = '';
    // //읽어오기
    await product.doc('2210').get().then((doc) =>
      temp = jsonEncode(doc.data())
    );

    QuestionModel q = QuestionModel.fromJson(json.decode(temp));
    //String as = jsonEncode(q.toJson());

    //print(q.toJson());
    //print(jsonEncode(q.toJson()));
    return Task.fromJson(json.decode(temp));
  }
}