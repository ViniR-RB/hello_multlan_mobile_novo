import 'dart:developer';

import 'package:geolocator/geolocator.dart';
import 'package:hello_multlan/app/core/either/either.dart';
import 'package:hello_multlan/app/core/exceptions/app_exception.dart';
import 'package:hello_multlan/app/core/extensions/async_result_either.dart';
import 'package:hello_multlan/app/core/extensions/stream_result_either.dart';
import 'package:hello_multlan/app/data/exceptions/geo_locator.exception.dart';
import 'package:hello_multlan/app/data/repositories/geo_locator/models/latitude_longitude_model.dart';
import 'package:hello_multlan/app/data/services/geo_locator/i_geo_locator_service.dart';

class GeoLocatoryServiceImpl implements IGeoLocatorService {
  @override
  AsyncResultEither<AppException, LatitudeLongitudeModel>
  getCurrentLocation() async {
    try {
      bool serviceEnabled;
      LocationPermission permission;

      serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return Failure(GeoLocatoryException('location_service_disabled'));
      }
      permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          return Failure(
            GeoLocatoryException('location_permission_denied'),
          );
        }
      }
      if (permission == LocationPermission.deniedForever) {
        return Failure(
          GeoLocatoryException('location_permission_denied_forever'),
        );
      }
      Position position = await Geolocator.getCurrentPosition();

      return Success(
        LatitudeLongitudeModel.fromData(
          latitude: position.latitude,
          longitude: position.longitude,
        ),
      );
    } catch (e, s) {
      log('Error getting current location: $e', error: e, stackTrace: s);
      throw GeoLocatoryException(
        'unknownError',
        StackTrace.current,
        e.toString(),
      );
    }
  }

  @override
  AsyncResultEither<AppException, LatitudeLongitudeModel> getLocationByAddress(
    String address,
  ) {
    // TODO: implement getLocationByAddress
    throw UnimplementedError();
  }

  @override
  StreamResultEither<AppException, LatitudeLongitudeModel>
  watchPosition() async* {
    try {
      bool serviceEnabled;
      LocationPermission permission;

      serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        yield Failure(GeoLocatoryException('location_service_disabled'));
        return;
      }

      permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          yield Failure(GeoLocatoryException('location_permission_denied'));
          return;
        }
      }
      if (permission == LocationPermission.deniedForever) {
        yield Failure(
          GeoLocatoryException('location_permission_denied_forever'),
        );
        return;
      }

      yield* Geolocator.getPositionStream(
            locationSettings: const LocationSettings(
              accuracy: LocationAccuracy.high,
              distanceFilter: 2,
            ),
          )
          .map((position) {
            return Success(
              LatitudeLongitudeModel.fromData(
                latitude: position.latitude,
                longitude: position.longitude,
              ),
            );
          })
          .handleError((e, s) {
            return Failure(
              GeoLocatoryException('unknownError', s, e.toString()),
            );
          });
    } catch (e, s) {
      log('Error watching location: $e', error: e, stackTrace: s);
      yield Failure(
        GeoLocatoryException('unknownError', s, e.toString()),
      );
    }
  }
}
