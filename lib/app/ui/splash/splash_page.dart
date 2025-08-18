import 'package:flutter/material.dart';
import 'package:hello_multlan/app/core/config/enviroment.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text(Enviroment.apiUrl)));
  }
}
