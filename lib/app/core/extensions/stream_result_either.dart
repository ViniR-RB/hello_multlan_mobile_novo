import 'dart:async';

import 'package:hello_multlan/app/core/either/either.dart';
import 'package:hello_multlan/app/core/exceptions/app_exception.dart';

typedef StreamResultEither<L extends AppException, R> = Stream<Either<L, R>>;

extension StreamResultEitherExtension<L extends AppException, R>
    on StreamResultEither<L, R> {
  StreamResultEither<L, T> map<T>(T Function(R value) mapper) {
    return asyncMap((either) async {
      return either.when(
        onSuccess: (value) => Success<L, T>(mapper(value)),
        onFailure: (error) => Failure<L, T>(error),
      );
    });
  }

  StreamResultEither<L, T> flatMap<T>(
    StreamResultEither<L, T> Function(R value) mapper,
  ) {
    return asyncExpand((either) {
      return either.when(
        onSuccess: (value) => mapper(value),
        onFailure: (error) => Stream.value(Failure<L, T>(error)),
      );
    });
  }

  StreamResultEither<L, R> onSuccess(void Function(R value) action) {
    return map((value) {
      action(value);
      return value;
    });
  }

  StreamResultEither<L, R> onFailure(void Function(L error) action) {
    return asyncMap((either) async {
      return either.when(
        onSuccess: (value) => Success<L, R>(value),
        onFailure: (error) {
          action(error);
          return Failure<L, R>(error);
        },
      );
    });
  }
}
