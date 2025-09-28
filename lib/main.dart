import 'package:flutter/material.dart';
import 'package:realestateproject/routes/app_pages.dart';
import 'package:realestateproject/routes/routes.dart';

void main() {
  runApp(
    MaterialApp(
      initialRoute: Routes.login,
      routes: AppPages.routes,
      debugShowCheckedModeBanner: false,
    ),
  );
}
