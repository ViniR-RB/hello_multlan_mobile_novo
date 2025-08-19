import 'package:hello_multlan/app/data/dtos/auth/credentials.dart';
import 'package:hello_multlan/app/ui/login/commands/login_command.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'login_controller.g.dart';

class LoginController {
  final LoginCommand _loginCommand;

  LoginController({required LoginCommand loginCommand})
    : _loginCommand = loginCommand;

  Future<void> login(Credentials credentials) =>
      _loginCommand.execute(credentials);
}

@riverpod
LoginController loginController(Ref ref) {
  return LoginController(
    loginCommand: ref.read(loginCommandProvider.notifier),
  );
}
