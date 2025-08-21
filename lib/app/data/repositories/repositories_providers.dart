import 'package:hello_multlan/app/data/repositories/auth/auth_repository_impl.dart';
import 'package:hello_multlan/app/data/repositories/auth/i_auth_repository.dart';
import 'package:hello_multlan/app/data/repositories/box/box_repository_impl.dart';
import 'package:hello_multlan/app/data/repositories/box/i_box_repository.dart';
import 'package:hello_multlan/app/data/repositories/geo_locator/geo_locator_repository_impl.dart';
import 'package:hello_multlan/app/data/repositories/geo_locator/i_geo_locator_repository.dart';
import 'package:hello_multlan/app/data/services/services_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'repositories_providers.g.dart';

@riverpod
IAuthRepository authRepository(Ref ref) {
  return AuthRepositoryImpl(
    localStorageService: ref.read(
      localStorageServiceProvider,
    ),
    authService: ref.read(
      authServiceProvider,
    ),
  );
}

@riverpod
IGeoLocatorRepository geoLocatorRepository(Ref ref) {
  return GeoLocatorRepositoryImpl(
    geoLocatorService: ref.read(
      geoLocatorServiceProvider,
    ),
  );
}

@riverpod
IBoxRepository boxRepository(Ref ref) {
  return BoxRepositoryImpl(
    boxService: ref.read(
      boxServiceProvider,
    ),
  );
}
