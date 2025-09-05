import 'package:cinebox/data/core/rest_client/backend_rest_client_providert.dart';
import 'package:cinebox/data/core/rest_client/tmdb_rest_client_providert.dart';
import 'package:cinebox/data/services/google_signin/google_signin_service.dart';
import 'package:cinebox/data/services/google_signin/google_signin_service_impl.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'auth/auth_service.dart';
import 'local_storage/local_storage_service.dart';
import 'local_storage/local_storage_service_impl.dart';
import 'tmdb/tmdb_service.dart';

part 'services_providers.g.dart';

@Riverpod(keepAlive: true)
LocalStorageService localStorageService(Ref ref) {
  return LocalStorageServiceImpl(flutterSecureStorage: FlutterSecureStorage());
}

@riverpod
GoogleSigninService googleSigninService(Ref ref) {
  return GoogleSigninServiceImpl();
}

@riverpod
AuthService authService(Ref ref) {
  return AuthService(
    ref.read(backendRestClientProvider),
    baseUrl: 'http://192.168.1.110:8080',
  );
}

@riverpod
TmdbService tmdbService(Ref ref) {
  return TmdbService(
    ref.read(tmdbRestClientProvider),
  );
}
