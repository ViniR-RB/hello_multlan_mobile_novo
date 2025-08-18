import 'package:flutter/material.dart';
import 'package:hello_multlan/app/ui/splash/splash_page.dart';

class AppWidget extends StatelessWidget {
  const AppWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hello Multlan',
      theme: ThemeData(primarySwatch: Colors.blue),
      routes: {"/": (_) => SplashPage()},
    );
  }
}
