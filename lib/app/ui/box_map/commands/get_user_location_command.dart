import 'dart:async';

import 'package:hello_multlan/app/core/exceptions/app_exception.dart';
import 'package:hello_multlan/app/data/repositories/geo_locator/models/latitude_longitude_model.dart';
import 'package:hello_multlan/app/data/repositories/repositories_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'get_user_location_command.g.dart';

@riverpod
class GetUserLocationCommand extends _$GetUserLocationCommand {
  StreamSubscription? _subscription;

  @override
  Future<LatitudeLongitudeModel?> build() async => null;

  Future<void> execute() async {
    final geoLocatoryRepository = ref.read(geoLocatorRepositoryProvider);

    _subscription?.cancel();

    _subscription = geoLocatoryRepository.watchUserLocation().listen((result) {
      result.when(
        onSuccess: (LatitudeLongitudeModel latLong) {
          state = AsyncData(latLong);
        },
        onFailure: (AppException error) {
          state = AsyncError(error, StackTrace.current);
        },
      );
    });
  }

  void dispose() {
    _subscription?.cancel();
  }
}
