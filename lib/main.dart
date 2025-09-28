import 'package:flutter/material.dart';
import 'package:realestateproject/routes/app_pages.dart';
import 'package:realestateproject/routes/routes.dart';
import 'package:realestateproject/screens/login/login_screen.dart';

void main() {
  runApp(
    MaterialApp(
      initialRoute: Routes.home,
      routes: AppPages.routes,
      debugShowCheckedModeBanner: false,
    ),
  );
}
