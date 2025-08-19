import 'package:hello_multlan/app/core/exceptions/app_exception.dart';
import 'package:hello_multlan/app/core/extensions/async_result_either.dart';
import 'package:hello_multlan/app/core/extensions/stream_result_either.dart';
import 'package:hello_multlan/app/data/repositories/geo_locator/models/latitude_longitude_model.dart';

abstract interface class IGeoLocatorRepository {
  AsyncResultEither<AppException, LatitudeLongitudeModel> getCurrentLocation();
  StreamResultEither<AppException, LatitudeLongitudeModel> watchUserLocation();
}
