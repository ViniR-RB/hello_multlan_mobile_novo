import 'package:dio/dio.dart';
import 'package:hello_multlan/app/core/config/constants.dart';
import 'package:hello_multlan/app/core/either/either.dart';
import 'package:hello_multlan/app/core/either/unit.dart';
import 'package:hello_multlan/app/core/exceptions/app_exception.dart';
import 'package:hello_multlan/app/core/extensions/async_result_either.dart';
import 'package:hello_multlan/app/data/exceptions/auth_repository.exception.dart';
import 'package:hello_multlan/app/data/repositories/auth/i_auth_repository.dart';
import 'package:hello_multlan/app/data/repositories/auth/models/user_model.dart';
import 'package:hello_multlan/app/data/services/auth/auth_service.dart';
import 'package:hello_multlan/app/data/services/local_storage/i_local_storage.dart';

class AuthRepositoryImpl implements IAuthRepository {
  final AuthService _authService;
  final ILocalStorageService _localStorageService;
  AuthRepositoryImpl({
    required AuthService authService,
    required ILocalStorageService localStorageService,
  }) : _authService = authService,
       _localStorageService = localStorageService;

  @override
  AsyncResultEither<AppException, Unit> login(credentials) async {
    try {
      final resultLogin = await _authService.login(
        email: credentials.email,
        password: credentials.password,
      );

      await Future.wait([
        _localStorageService.set(
          Constants.accessToken,
          resultLogin.accessToken,
        ),
        _localStorageService.set(
          Constants.refreshToken,
          resultLogin.refreshToken,
        ),
      ]);

      return Success(Unit());
    } on DioException catch (e, s) {
      return switch (e) {
        DioException(
          response: Response(
            statusCode: 401,
            data: {
              "statusCode": 401,
              "message": "E-mail or Password is not match",
            },
          ),
        ) =>
          Failure(AuthRepositoryException("invalidCredentials")),
        _ => throw AuthRepositoryException("unknownError", s),
      };
    }
  }

  @override
  AsyncResultEither<AppException, bool> userLogged() async {
    final accessTokenResult = await _localStorageService.get(
      Constants.accessToken,
    );

    return accessTokenResult.when(
      onSuccess: (_) => Success(true),
      onFailure: (_) => Success(false),
    );
  }

  @override
  AsyncResultEither<AppException, UserModel> getMe() async {
    try {
      final getMeResult = await _authService.getMe();

      await _localStorageService.set(
        Constants.user,
        getMeResult.toJson(),
      );

      return Success(getMeResult);
    } on DioException catch (e) {
      return switch (e) {
        DioException(
          response: Response(
            statusCode: 401,
            data: {
              "statusCode": 401,
              "message": "Unauthorized",
            },
          ),
        ) =>
          Failure(AuthRepositoryException("unauthorized")),
        _ => throw AuthRepositoryException("unknownError"),
      };
    }
  }
}
