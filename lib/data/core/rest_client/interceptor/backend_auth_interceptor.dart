import 'package:cinebox/core/result/result.dart';
import 'package:cinebox/data/services/services_providers.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class BackendAuthInterceptor extends Interceptor {
  final Ref _ref;

  BackendAuthInterceptor({required Ref ref}) : _ref = ref;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final localStorage = _ref.read(localStorageServiceProvider);
    final idToken = await localStorage.getIdToken();
    if (idToken case Success(value: final token)) {
      options.headers['Authorrization'] = 'Bearer $token';
    }
    handler.next(options);
  }
}
