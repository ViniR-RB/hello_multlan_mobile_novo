import 'package:hello_multlan/app/core/exceptions/app_exception.dart';
import 'package:hello_multlan/app/core/extensions/async_result_either.dart';
import 'package:hello_multlan/app/core/extensions/stream_result_either.dart';
import 'package:hello_multlan/app/data/repositories/geo_locator/i_geo_locator_repository.dart';
import 'package:hello_multlan/app/data/repositories/geo_locator/models/latitude_longitude_model.dart';
import 'package:hello_multlan/app/data/services/geo_locator/i_geo_locator_service.dart';

class GeoLocatorRepositoryImpl implements IGeoLocatorRepository {
  final IGeoLocatorService _geoLocatorService;

  GeoLocatorRepositoryImpl({required IGeoLocatorService geoLocatorService})
    : _geoLocatorService = geoLocatorService;

  @override
  AsyncResultEither<AppException, LatitudeLongitudeModel> getCurrentLocation() {
    return _geoLocatorService.getCurrentLocation();
  }

  @override
  StreamResultEither<AppException, LatitudeLongitudeModel> watchUserLocation() {
    return _geoLocatorService.watchPosition();
  }
}
