import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:hello_multlan/app/core/config/enviroment.dart';
import 'package:hello_multlan/app/data/core/rest_client/interceptors/auth_interceptor.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

class RestClient extends DioForNative {
  RestClient({required Ref ref})
    : super(
        BaseOptions(
          baseUrl: Enviroment.apiUrl,
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 60),
        ),
      ) {
    interceptors.addAll([
      LogInterceptor(
        requestBody: true,
        responseBody: true,
      ),
      AuthInterceptor(ref: ref, restClient: this),
    ]);
  }
  RestClient get auth {
    options.extra["DIO_AUTH_KEY"] = true;
    return this;
  }

  RestClient get unauth {
    options.extra["DIO_AUTH_KEY"] = false;
    return this;
  }
}

RestClient restClient(Ref ref) {
  return RestClient(ref: ref);
}
