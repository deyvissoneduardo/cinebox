import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../config/env.dart';

part 'tmdb_rest_client_providert.g.dart';

@Riverpod(keepAlive: true)
Dio tmdbRestClient(Ref ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.themoviedb.org/3',
      connectTimeout: const Duration(seconds: 60),
      receiveTimeout: const Duration(seconds: 60),
    ),
  );

  dio.options.headers['Authorization'] = 'Bearer ${Env.theMovieApiKey}';
  dio.options.headers['Content-Type'] = 'application/json';
  dio.interceptors.addAll(
    [
      LogInterceptor(
        responseBody: true,
        requestBody: true,
        error: true,
        request: true,
        requestHeader: true,
        responseHeader: false,
      ),
    ],
  );

  return dio;
}
