import 'package:hello_multlan/app/core/either/unit.dart';
import 'package:hello_multlan/app/core/exceptions/app_exception.dart';
import 'package:hello_multlan/app/data/dtos/auth/credentials.dart';
import 'package:hello_multlan/app/data/repositories/auth/i_auth_repository.dart';
import 'package:hello_multlan/app/data/repositories/repositories_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'login_command.g.dart';

@riverpod
class LoginCommand extends _$LoginCommand {
  @override
  Future<Unit?> build() async => null;

  Future<void> execute(Credentials credentials) async {
    final IAuthRepository repository = ref.read(authRepositoryProvider);

    state = AsyncLoading();

    final result = await repository.login(credentials);

    result.when(
      onSuccess: (_) {
        state = AsyncData(Unit());
      },
      onFailure: (AppException error) {
        state = AsyncError(error, StackTrace.current);
      },
    );
  }
}
