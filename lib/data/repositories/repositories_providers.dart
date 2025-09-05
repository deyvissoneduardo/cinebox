import 'package:cinebox/data/repositories/auth/auth_repository_impl.dart';
import 'package:cinebox/data/repositories/tmdb/tmdb_repository_impl.dart';
import 'package:cinebox/data/services/services_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'auth/auth_repository.dart';
import 'tmdb/tmdb_repository.dart';

part 'repositories_providers.g.dart';

@riverpod
AuthRepository authRepository(Ref ref) {
  return AuthRepositoryImpl(
    localStorageService: ref.read(localStorageServiceProvider),
    googleSigninService: ref.read(googleSigninServiceProvider),
    authServive: ref.read(authServiceProvider),
  );
}

@riverpod
TmdbRepository tmdmRepository(Ref ref) {
  return TmdbRepositoryImpl(
    service: ref.read(tmdbServiceProvider),
  );
}
