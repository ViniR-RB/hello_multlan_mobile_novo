import 'package:hello_multlan/app/core/exceptions/app_exception.dart';
import 'package:hello_multlan/app/core/extensions/async_result_either.dart';
import 'package:hello_multlan/app/data/repositories/box/models/box_model.dart';

abstract interface class IBoxRepository {
  AsyncResultEither<AppException, List<BoxModel>> getAllBox();
}
