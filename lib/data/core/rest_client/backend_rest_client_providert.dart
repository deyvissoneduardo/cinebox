import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../config/env.dart';

part 'backend_rest_client_providert.g.dart';

@Riverpod(keepAlive: true)
Dio backendRestClient(Ref ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: Env.baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
    ),
  );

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
