import 'package:envied/envied.dart';
part 'env.g.dart';

@Envied()
abstract class Env {
  @EnviedField(varName: 'GOOGLE_API_KEY', obfuscate: true)
  static final String googleApiKey = _Env.googleApiKey;

  @EnviedField(varName: 'BACKEND_BASE_URL', obfuscate: true)
  static final String baseUrl = _Env.baseUrl;

  @EnviedField(varName: 'THE_MOVIEDB_API_KEY', obfuscate: true)
  static final String theMovieApiKey = _Env.theMovieApiKey;
}
