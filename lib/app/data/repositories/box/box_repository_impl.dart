import 'dart:developer';

import 'package:hello_multlan/app/core/either/either.dart';
import 'package:hello_multlan/app/core/exceptions/app_exception.dart';
import 'package:hello_multlan/app/core/extensions/async_result_either.dart';
import 'package:hello_multlan/app/data/exceptions/box_repository.exception.dart';
import 'package:hello_multlan/app/data/repositories/box/models/box_model.dart';
import 'package:hello_multlan/app/data/services/box/box_service.dart';

import './i_box_repository.dart';

class BoxRepositoryImpl implements IBoxRepository {
  final BoxService _boxService;

  BoxRepositoryImpl({required BoxService boxService})
    : _boxService = boxService;

  @override
  AsyncResultEither<AppException, List<BoxModel>> getAllBox() async {
    try {
      final boxListResponse = await _boxService.getAllBoxes();

      return Success(boxListResponse);
    } catch (e, s) {
      log("Erro in fetching boxes: $e", error: e, stackTrace: s);
      throw BoxRepositoryException("unknownError", s, e.toString());
    }
  }
}
