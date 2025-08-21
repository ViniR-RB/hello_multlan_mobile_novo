import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hello_multlan/app/data/core/rest_client/rest_client.dart';
import 'package:hello_multlan/app/data/services/auth/auth_service.dart';
import 'package:hello_multlan/app/data/services/box/box_service.dart';
import 'package:hello_multlan/app/data/services/geo_locator/geo_locator_service_impl.dart';
import 'package:hello_multlan/app/data/services/geo_locator/i_geo_locator_service.dart';
import 'package:hello_multlan/app/data/services/local_storage/i_local_storage.dart';
import 'package:hello_multlan/app/data/services/local_storage/local_storage_impl.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'services_providers.g.dart';

@Riverpod(keepAlive: true)
ILocalStorageService localStorageService(Ref ref) {
  return LocalStorageServiceImpl(
    FlutterSecureStorage(
      aOptions: const AndroidOptions(encryptedSharedPreferences: true),
    ),
  );
}

@riverpod
AuthService authService(Ref ref) {
  return AuthService(
    ref.watch(restClientProvider),
  );
}

@riverpod
IGeoLocatorService geoLocatorService(Ref ref) {
  return GeoLocatoryServiceImpl();
}

@riverpod
BoxService boxService(Ref ref) {
  return BoxService(
    ref.watch(restClientProvider),
  );
}
