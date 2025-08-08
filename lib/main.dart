import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:tridproject/list_3d.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',

      home: List3D(),
      // const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}
