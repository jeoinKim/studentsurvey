import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'dart:convert';
import 'package:survey_kit/survey_kit.dart';
import 'package:intl/intl.dart';

class SurveyViewController extends GetxController{
  static SurveyViewController get to => Get.find();

  CollectionReference<Map<String, dynamic>> product = FirebaseFirestore.instance.collection('question');
  CollectionReference<Map<String, dynamic>> ans = FirebaseFirestore.instance.collection('answer');
  //DocumentReference product = FirebaseFirestore.instance.collection('question').doc('2210');


  Future<Task> getJsonTask() async {
    // final taskJson = await rootBundle.loadString('example_json.json');
    // final taskMap = json.decode(taskJson);
    String temp = '';
    // //읽어오기
    await product.doc(getToday()).get().then((doc) =>
      temp = jsonEncode(doc.data())
    );

    //QuestionModel q = QuestionModel.fromJson(json.decode(temp));
    //String as = jsonEncode(q.toJson());

    //print(q.toJson());
    //print(jsonEncode(q.toJson()));
    return Task.fromJson(json.decode(temp));
  }

  String getToday() {
    DateTime now = DateTime.now();
    DateFormat formatter = DateFormat('yyMM');
    String strToday = formatter.format(now);
    return strToday;
  }

  submit(SurveyResult result) async {
    bool sameName = false;

    DateTime now = DateTime.now();
    DateFormat formatter = DateFormat('yyMM');
    String strToday = formatter.format(now);

    String name = result.results[1].results[0].result;

    await ans.doc(strToday).collection('data').get().then((value) => value.docs.forEach((element) {
      if(element.id == name){
        sameName = true;
      }
    }));

    if(sameName){
      Get.toNamed('/complete', arguments: false);
      return;
    }else{
      await ans.doc(getToday()).collection('data').doc(name).set(result.toJson());
      Get.toNamed('/complete', arguments: true);
    }
  }
}