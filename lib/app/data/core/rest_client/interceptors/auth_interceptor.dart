import 'package:dio/dio.dart';
import 'package:hello_multlan/app/core/config/constants.dart';
import 'package:hello_multlan/app/data/core/rest_client/rest_client.dart';
import 'package:hello_multlan/app/data/services/local_storage/i_local_storage.dart';
import 'package:hello_multlan/app/data/services/services_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

final class AuthInterceptor extends Interceptor {
  final Ref _ref;
  final RestClient _restClient;

  AuthInterceptor({
    required final Ref ref,
    required final RestClient restClient,
  }) : _ref = ref,
       _restClient = restClient;

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final RequestOptions(:headers, :extra) = options;
    const authHeaderKey = "Authorization";
    headers.remove(authHeaderKey);

    if (headers case {"DIO_AUTH_KEY": true}) {
      final localStorageService = _ref.read<ILocalStorageService>(
        localStorageServiceProvider,
      );

      final acessTokenResult = await localStorageService.get(
        Constants.accessToken,
      );

      acessTokenResult.onSuccess((accessToken) {
        headers.addAll({authHeaderKey: 'Bearer $accessToken'});
      });
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    handler.next(err);
  }
}
