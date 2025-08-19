import 'package:flutter/widgets.dart';
import 'package:hello_multlan/app/core/exceptions/app_exception.dart';
import 'package:hello_multlan/l10n/app_localizations.dart';

sealed class ErrorTranslator {
  static String translate(BuildContext context, AppException exception) {
    final l10n = AppLocalizations.of(context)!;
    switch (exception.code) {
      case "network_error":
        return l10n.networkError;
      case "invalid_credentials":
        return l10n.invalidCredentials;
      case "local_storage_not_found_key":
        return l10n.localStorageNotFoundKey;
      case "unauthorized":
        return l10n.unauthorized;
      case "location_service_disabled":
        return l10n.locationServiceDisabled;
      default:
        return l10n.unknownError;
    }
  }
}
