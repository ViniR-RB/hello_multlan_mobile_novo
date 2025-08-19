import 'package:flutter/material.dart';
// ignore: depend_on_referenced_packages
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:hello_multlan/app/ui/box_hub/box_hub_page.dart';
import 'package:hello_multlan/app/ui/box_map/box_map_page.dart';
import 'package:hello_multlan/app/ui/login/login_page.dart';
import 'package:hello_multlan/app/ui/splash/splash_page.dart';
import 'package:hello_multlan/l10n/app_localizations.dart';

class AppWidget extends StatelessWidget {
  const AppWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hello Multlan',
      theme: ThemeData(primarySwatch: Colors.blue),
      localizationsDelegates: [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: [Locale("en"), Locale("pt")],
      routes: {
        "/": (_) => SplashPage(),
        "/login": (_) => LoginPage(),
        "/box/hub": (_) => BoxHubPage(),
        "/box/map": (_) => BoxMapPage(),
      },
    );
  }
}
