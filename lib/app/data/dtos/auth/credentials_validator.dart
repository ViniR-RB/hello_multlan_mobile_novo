import 'package:hello_multlan/app/data/dtos/auth/credentials.dart';
import 'package:lucid_validation/lucid_validation.dart';

class CredentialsValidator extends LucidValidator<Credentials> {
  CredentialsValidator() {
    ruleFor(
      (credentials) => credentials.email,
      key: "email",
    ).notEmpty().validEmail();

    ruleFor(
      (credentials) => credentials.password,
      key: "password",
    ).notEmpty().minLength(6);
  }
}
