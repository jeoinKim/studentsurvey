import 'package:flutter/material.dart';
import 'package:studentsurvey/controller/createController.dart';
import 'package:get/get.dart';

var defaultBackgroundColor = Colors.grey[300];
var appBarColor = Colors.grey[900];
var myAppBar = AppBar(
  automaticallyImplyLeading: false, // Don't show the leading button
  backgroundColor: appBarColor,
  centerTitle: false,
  title: Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      Text('빵샘의 홈페이지'),
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ElevatedButton(
            onPressed: () {

              },
            child: Text('학생별'),
          ),
          SizedBox(width: 20,),
          ElevatedButton(
            onPressed: () {  },
            child: Text('문제별'),
          ),
          SizedBox(width: 20,),
          ElevatedButton(
            onPressed: () {
              Get.toNamed('/create');
            },
            child: Text('설문지 작성'),
          ),
        ],
      ),
    ],
  ),
);

var myCreateAppBar = AppBar(
  automaticallyImplyLeading: false, // Don't show the leading button
  backgroundColor: appBarColor,
  centerTitle: false,
  title: Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      Text('설문지 작성 페이지'),
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ElevatedButton(
            onPressed: () {

              CreateController.to.test();
            },
            child: Text('불러오기'),
          ),
          SizedBox(width: 20,),
          ElevatedButton(
            onPressed: () {

              CreateController.to.test();
            },
            child: Text('미리보기'),
          ),
          SizedBox(width: 20,),
          ElevatedButton(
            onPressed: () {
              CreateController.to.submit();
            },
            child: Text('제출하기'),
          ),
          SizedBox(width: 20,),
          ElevatedButton(
            onPressed: () {
              Get.back();
            },
            child: Text('돌아가기'),
          ),
        ],
      ),
    ],
  ),
);

var drawerTextColor = TextStyle(
  color: Colors.grey[600],
);
var tilePadding = const EdgeInsets.only(left: 8.0, right: 8, top: 8);
var myDrawer = Drawer(
  backgroundColor: Colors.grey[300],
  elevation: 0,
  child: Column(
    children: [
      DrawerHeader(
        child: Icon(
          Icons.favorite,
          size: 64,
        ),
      ),
      Padding(
        padding: tilePadding,
        child: ListTile(
          leading: Icon(Icons.home),
          title: Text(
            '월별 결과',
            style: drawerTextColor,
          ),
        ),
      ),
      Padding(
        padding: tilePadding,
        child: ListTile(
          leading: Icon(Icons.settings),
          title: Text(
            '학생별 결과',
            style: drawerTextColor,
          ),
        ),
      ),
      Padding(
        padding: tilePadding,
        child: ListTile(
          leading: Icon(Icons.info),
          title: Text(
            'A B O U T',
            style: drawerTextColor,
          ),
        ),
      ),
      Padding(
        padding: tilePadding,
        child: ListTile(
          leading: Icon(Icons.logout),
          title: Text(
            'L O G O U T',
            style: drawerTextColor,
          ),
        ),
      ),
    ],
  ),
);
