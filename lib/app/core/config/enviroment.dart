import 'package:envied/envied.dart';

part 'enviroment.g.dart';

@Envied(path: '.env')
abstract class Enviroment {
  @EnviedField(varName: 'API_URL', obfuscate: true)
  static final String apiUrl = _Enviroment.apiUrl;

  @EnviedField(varName: 'PUBLIC_STORAGE', obfuscate: true)
  static final String publicStorage = _Enviroment.publicStorage;
}
