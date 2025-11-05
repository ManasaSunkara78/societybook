import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:societybook/controller/dependency.dart';
import 'package:societybook/views/loginpage.dart';

void main() {
  
  DependencyInjection.init();
  runApp(const SocietyBookApp());
}

class SocietyBookApp extends StatelessWidget {
  const SocietyBookApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Society Book",
      theme: ThemeData(primarySwatch: Colors.orange),
      home: LoginPage(),
    );
  }
}
