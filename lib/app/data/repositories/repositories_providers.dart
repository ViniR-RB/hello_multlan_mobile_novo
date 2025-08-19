import 'package:hello_multlan/app/data/repositories/auth/auth_repository_impl.dart';
import 'package:hello_multlan/app/data/repositories/auth/i_auth_repository.dart';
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
