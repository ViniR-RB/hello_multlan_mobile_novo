import 'package:hello_multlan/app/core/either/unit.dart';
import 'package:hello_multlan/app/core/exceptions/app_exception.dart';
import 'package:hello_multlan/app/core/extensions/async_result_either.dart';

abstract interface class ILocalStorageService {
  AsyncResultEither<AppException, String> get(String key);
  AsyncResultEither<AppException, Unit> set(String key, String value);
}
