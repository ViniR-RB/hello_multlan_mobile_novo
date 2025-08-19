import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hello_multlan/app/core/exceptions/app_exception.dart';
import 'package:hello_multlan/app/core/extensions/error_translator.dart';
import 'package:hello_multlan/app/core/extensions/success_translator.dart';
import 'package:hello_multlan/app/data/dtos/auth/credentials.dart';
import 'package:hello_multlan/app/data/dtos/auth/credentials_validator.dart';
import 'package:hello_multlan/app/ui/core/utils/loader_message.dart';
import 'package:hello_multlan/app/ui/login/commands/login_command.dart';
import 'package:hello_multlan/app/ui/login/login_controller.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> with LoaderMessage {
  final validator = CredentialsValidator();
  final credentials = Credentials(
    email: '',
    password: '',
  );
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool formIsValid() {
    final result = validator.validate(credentials);
    print("Validating form ${result.isValid}");
    return result.isValid;
  }

  @override
  Widget build(BuildContext context) {
    final LoginController loginController = ref.read(loginControllerProvider);

    ref.listen(
      loginCommandProvider,
      (_, next) {
        next.whenOrNull(
          data: (data) {
            if (data == null) return;

            hiddenLoader();
            showSuccessSnackBar(
              SuccessTranslator.translate(context, "successInLogin"),
            );
            // Navigator.of(
            //   context,
            // ).pushNamedAndRemoveUntil("/box/hub", (route) => false);
          },
          loading: () => showLoader(),
          error: (error, stackStrace) {
            hiddenLoader();
            if (error is AppException) {
              showErrorSnackBar(ErrorTranslator.translate(context, error));
            }
          },
        );
      },
    );

    return Scaffold(
      body: Form(
        autovalidateMode: AutovalidateMode.onUserInteraction,
        key: _formKey,
        child: Column(
          children: [
            TextFormField(
              onChanged: credentials.setEmail,
              decoration: const InputDecoration(hintText: 'Email'),
              validator: validator.byField(credentials, "email"),
            ),
            TextFormField(
              onChanged: credentials.setPassword,
              decoration: const InputDecoration(hintText: 'Password'),
              validator: validator.byField(credentials, "password"),
            ),
            ListenableBuilder(
              listenable: credentials,
              builder: (_, _) => ElevatedButton(
                onPressed: formIsValid() == true
                    ? () {
                        final valid =
                            _formKey.currentState?.validate() ?? false;

                        if (valid) {
                          loginController.login(credentials);
                        }
                      }
                    : null,
                child: Text("Login"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
