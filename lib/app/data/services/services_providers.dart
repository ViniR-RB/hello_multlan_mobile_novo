import 'package:flutter_secure_storage/flutter_secure_storage.dart';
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
