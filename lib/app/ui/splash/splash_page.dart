import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hello_multlan/app/ui/splash/commands/check_user_logged_command.dart';
import 'package:hello_multlan/app/ui/splash/splash_page_controller.dart';

class SplashPage extends ConsumerStatefulWidget {
  const SplashPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _SplashPageState();
}

class _SplashPageState extends ConsumerState<SplashPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(splashPageControllerProvider).checkLoginAndRedirect();
    });
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(checkUserLoggedCommandProvider, (_, next) {
      next.when(
        loading: () => null,
        error: (error, stackTrace) {
          if (context.mounted) {
            Navigator.of(
              context,
            ).pushNamedAndRemoveUntil("/login", (route) => false);
          }
        },
        data: (hasLoggedUser) {
          if (hasLoggedUser == null) {
            return;
          }

          final path = switch (hasLoggedUser) {
            true => '/box/hub',
            false => '/login',
            _ => '/login',
          };

          if (path.isNotEmpty && context.mounted) {
            Navigator.of(
              context,
            ).pushNamedAndRemoveUntil(path, (route) => false);
          }
        },
      );
    });

    return Scaffold(
      body: Center(
        child: Text("Splash Page"),
      ),
    );
  }
}
