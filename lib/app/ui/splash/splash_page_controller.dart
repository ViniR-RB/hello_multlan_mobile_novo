import 'package:hello_multlan/app/ui/splash/commands/check_user_logged_command.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'splash_page_controller.g.dart';

class SplashPageController {
  final CheckUserLoggedCommand _checkUserLoggedCommand;

  SplashPageController({required CheckUserLoggedCommand checkUserLoggedCommand})
    : _checkUserLoggedCommand = checkUserLoggedCommand;

  void checkLoginAndRedirect() => _checkUserLoggedCommand.execute();
}

@riverpod
SplashPageController splashPageController(Ref ref) {
  return SplashPageController(
    checkUserLoggedCommand: ref.read(checkUserLoggedCommandProvider.notifier),
  );
}
