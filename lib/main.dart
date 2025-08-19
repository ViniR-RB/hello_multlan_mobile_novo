import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hello_multlan/app/app_widget.dart';
import 'package:hello_multlan/app/ui/error/error_page.dart';

void main() {
  runZonedGuarded(
    () {
      WidgetsFlutterBinding.ensureInitialized();
      FlutterError.onError = (FlutterErrorDetails details) {
        FlutterError.presentError(details);
        Zone.current.handleUncaughtError(
          details.exception,
          details.stack ?? StackTrace.current,
        );
      };

      runApp(ProviderScope(child: AppWidget()));
    },
    (error, stackTrace) {
      log("Houve um erro inesperado", error: error, stackTrace: stackTrace);

      runApp(
        ProviderScope(
          child: ErrorPage(
            errorMessage: error.toString(),
            stack: stackTrace,
            onRestart: () => restartApp(),
          ),
        ),
      );
    },
  );
}

void restartApp() {
  WidgetsBinding.instance.reassembleApplication();
  main();
}
