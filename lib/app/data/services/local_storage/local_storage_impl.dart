import 'dart:developer';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hello_multlan/app/core/either/either.dart';
import 'package:hello_multlan/app/core/either/unit.dart';
import 'package:hello_multlan/app/core/exceptions/app_exception.dart';
import 'package:hello_multlan/app/core/extensions/async_result_either.dart';
import 'package:hello_multlan/app/data/exceptions/local_storage.exception.dart';
import 'package:hello_multlan/app/data/services/local_storage/i_local_storage.dart';

final class LocalStorageServiceImpl implements ILocalStorageService {
  final FlutterSecureStorage _localStorage;

  LocalStorageServiceImpl(this._localStorage);

  @override
  AsyncResultEither<AppException, String> get(String key) async {
    try {
      final value = await _localStorage.read(key: key);

      if (value == null) {
        return Failure(LocalStorageNotFoundKeyException());
      }

      return Success(value);
    } catch (e, s) {
      log("Error getting value for key $key: $e", stackTrace: s);
      throw LocalStorageException("unknownError", s);
    }
  }

  @override
  AsyncResultEither<AppException, Unit> set(String key, String value) async {
    try {
      await _localStorage.write(key: key, value: value);
      return Success(Unit());
    } catch (e, s) {
      log("Error setting value for key $key: $e", stackTrace: s);
      throw LocalStorageException("unknownError", s);
    }
  }
}
