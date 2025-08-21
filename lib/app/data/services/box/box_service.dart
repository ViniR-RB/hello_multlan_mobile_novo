import 'package:dio/dio.dart' hide Headers;
import 'package:hello_multlan/app/data/repositories/box/models/box_model.dart';
import 'package:retrofit/retrofit.dart';

part 'box_service.g.dart';

@RestApi()
abstract class BoxService {
  factory BoxService(
    Dio dio, {
    String? baseUrl,
    ParseErrorLogger? errorLogger,
  }) = _BoxService;

  @GET("/api/box")
  @Headers(<String, dynamic>{
    'DIO_AUTH_KEY': true,
  })
  Future<List<BoxModel>> getAllBoxes();
}
