import 'package:hello_multlan/app/core/exceptions/app_exception.dart';

class LocalStorageException extends AppException {
  LocalStorageException(super.code, [super.stackTrace, super.message]);
}

class LocalStorageNotFoundKeyException extends LocalStorageException {
  LocalStorageNotFoundKeyException([StackTrace? stackTrace, String? message])
    : super('local_storage_not_found_key', stackTrace, message);
}
