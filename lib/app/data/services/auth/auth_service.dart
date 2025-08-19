import 'package:dio/dio.dart' hide Headers;
import 'package:hello_multlan/app/data/repositories/auth/models/auth_tokens.dart';
import 'package:hello_multlan/app/data/repositories/auth/models/user_model.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

part 'auth_service.g.dart';

@RestApi()
abstract class AuthService {
  factory AuthService(
    Dio dio, {
    String? baseUrl,
    ParseErrorLogger? errorLogger,
  }) = _AuthService;

  @POST('/api/auth/login')
  Future<AuthTokens> login({
    @Field('email') required String email,
    @Field('password') required String password,
  });

  @GET("/api/auth/me")
  @Headers(<String, dynamic>{
    'DIO_AUTH_KEY': true,
  })
  Future<UserModel> getMe();
}
