import 'package:hello_multlan/app/core/either/unit.dart';
import 'package:hello_multlan/app/core/exceptions/app_exception.dart';
import 'package:hello_multlan/app/core/extensions/async_result_either.dart';
import 'package:hello_multlan/app/data/dtos/auth/credentials.dart';
import 'package:hello_multlan/app/data/repositories/auth/models/user_model.dart';

abstract interface class IAuthRepository {
  AsyncResultEither<AppException, bool> userLogged();
  AsyncResultEither<AppException, Unit> login(Credentials credentials);
  AsyncResultEither<AppException, UserModel> getMe();
}
