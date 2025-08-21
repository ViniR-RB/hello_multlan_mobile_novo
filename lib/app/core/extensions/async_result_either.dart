import 'dart:async';

import 'package:hello_multlan/app/core/either/either.dart';
import 'package:hello_multlan/app/core/exceptions/app_exception.dart';

typedef AsyncResultEither<L extends AppException, R> = Future<Either<L, R>>;

extension AsyncResultEitherExtension<L extends AppException, R>
    on AsyncResultEither<L, R> {
  AsyncResultEither<L, W> map<W extends Object>(
    FutureOr<W> Function(R success) fn,
  ) {
    return then(
      (result) => result
          .map(fn)
          .when(
            onSuccess: (success) async => Success<L, W>(await success),
            onFailure: (failure) => Failure<L, W>(failure),
          ),
    );
  }

  Future<W> when<W>({
    required W Function(R value) onSuccess,
    required W Function(L exception) onFailure,
  }) {
    return then(
      (result) => result.when(
        onSuccess: (value) => onSuccess(value),
        onFailure: (exception) => onFailure(exception),
      ),
    );
  }

  Future<R> getOrThrow() {
    return then((result) => result.getOrThrow());
  }

  AsyncResultEither<L, T> flatMap<T>(
    AsyncResultEither<L, T> Function(R value) mapper,
  ) async {
    try {
      final result = await this;

      return result.when(
        onSuccess: (value) => mapper(value),
        onFailure: (error) => Future.value(Failure<L, T>(error)),
      );
    } catch (e, stackTrace) {
      if (e is L) {
        return Future.value(Failure<L, T>(e));
      }
      rethrow;
    }
  }
}
