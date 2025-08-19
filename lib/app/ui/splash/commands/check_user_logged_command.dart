import 'package:hello_multlan/app/core/extensions/async_result_either.dart';
import 'package:hello_multlan/app/data/repositories/auth/i_auth_repository.dart';
import 'package:hello_multlan/app/data/repositories/repositories_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'check_user_logged_command.g.dart';

@riverpod
class CheckUserLoggedCommand extends _$CheckUserLoggedCommand {
  @override
  Future<bool?> build() async => null;

  Future<void> execute() async {
    if (!ref.mounted) return;
    final IAuthRepository repository = ref.read(authRepositoryProvider);

    state = AsyncLoading();

    final result = await repository.userLogged().map((_) async {
      await repository.getMe().map((_) async {
        if (!ref.mounted) return;
        state = AsyncData(true);
      });
    });

    result.onFailure((error) {
      if (!ref.mounted) return;
      state = AsyncError(error, StackTrace.current);
    });
  }
}
