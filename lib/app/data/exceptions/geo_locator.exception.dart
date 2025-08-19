import 'package:hello_multlan/app/core/exceptions/app_exception.dart';

class GeoLocatoryException extends AppException {
  GeoLocatoryException(super.code, [super.stackTrace, super.message]);
}
