import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:studentsurvey/view/admin.dart';
import 'package:studentsurvey/view/createQuestion.dart';
import 'package:studentsurvey/view/surveyView.dart';
import 'package:studentsurvey/view/completeView.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'controller/createController.dart';
import 'controller/surveyViewController.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      initialRoute: "/",
      getPages: [
        GetPage(name: "/", page: () => SurveyView(), binding: BindingsBuilder((){
          Get.put(SurveyViewController());
        })),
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