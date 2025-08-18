import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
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
      ],
      supportedLocales: [Locale("en"), Locale("pt")],
      routes: {"/": (_) => SplashPage()},
    );
  }
}
