import 'dart:developer';

import 'package:cinebox/core/result/result.dart';
import 'package:google_sign_in/google_sign_in.dart';

import './google_signin_service.dart';

class GoogleSigninServiceImpl implements GoogleSigninService {
  @override
  Future<Result<String>> isSignedIn() async {
    try {
      final logged = await GoogleSignIn.instance
          .attemptLightweightAuthentication();

      if (logged case GoogleSignInAccount(
        authentication: GoogleSignInAuthentication(:final idToken?),
      )) {
        return Success(idToken);
      }
      return Failure(Exception('Failure user is not google'));
    } catch (e, s) {
      log(
        'Failure user is not google',
        name: 'isSignedIn Google',
        error: e,
        stackTrace: s,
      );
      return Failure(Exception('Failure user is not google'));
    }
  }

  @override
  Future<Result<String>> signIn() async {
    try {
      final auth = await GoogleSignIn.instance.authenticate(
        scopeHint: ['email', 'profile', 'openid'],
      );

      if (auth.authentication case GoogleSignInAuthentication(
        :final idToken?,
      )) {
        return Success(idToken);
      }
      return Failure(Exception('Failure id token google'));
    } catch (e, s) {
      log(
        'Failure id token google',
        name: 'signIn Google',
        error: e,
        stackTrace: s,
      );
      return Failure(Exception('Failure id token google'));
    }
  }

  @override
  Future<Result<Unit>> signOut() async {
    try {
      await GoogleSignIn.instance.signOut();
      return successOfUnit();
    } catch (e, s) {
      log(
        'Failure signOut google',
        name: 'signOut Google',
        error: e,
        stackTrace: s,
      );
      return Failure(Exception('Failure signOut google'));
    }
  }
}
