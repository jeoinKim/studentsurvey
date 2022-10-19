import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:studentsurvey/view/admin.dart';
import 'package:studentsurvey/view/createQuestion.dart';
import 'package:studentsurvey/view/surveyView.dart';
import 'package:studentsurvey/view/completeView.dart';

import 'controller/createController.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      initialRoute: "/",
      getPages: [
        GetPage(name: "/", page: () => SurveyView()),
        GetPage(name: "/admin", page: () => AdminView()),
        GetPage(name: "/complete", page: () => CompleteView()),
        GetPage(
            name: "/create",
            page: () => CreateQuestion(),
            binding: BindingsBuilder((){
              Get.put(CreateController());
            }))
      ],
    );
  }
}