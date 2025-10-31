import 'package:flutter/material.dart';
import 'package:nav_app_cifo/details_page.dart';
import 'package:nav_app_cifo/home_page.dart';
import 'package:nav_app_cifo/product_page.dart';
import 'package:nav_app_cifo/profile_page.dart';
import 'package:nav_app_cifo/routes/app_router.dart';
import 'package:nav_app_cifo/second_page.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: goRouter,

      // home: HomePage(),
      // routes: {
      //   '/second': (context) => SecondPage(),
      //   '/second/profile': (context) => ProfilePage(),
      //   '/second/product': (context) => ProductPage(),
      //   '/second/product/details': (context) => DetailsPage(),
      // },
    );
  }
}
