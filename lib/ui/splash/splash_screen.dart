import 'package:cinebox/ui/core/widgets/loader_messages.dart';
import 'package:cinebox/ui/splash/commands/check_user_logged_command.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/theme/resource.dart';
import 'splash_view_model.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with LoaderAndMessages {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(splashViewModelProvider).checkLoginAndRedirect();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(
      checkUserLoggedCommandProvider,
      (previous, next) {
        next.whenOrNull(
          data: (data) {
            final path = switch (data) {
              true => '/login',
              false => '/home',
              _ => '',
            };
            if (path.isNotEmpty && context.mounted) {
              Navigator.pushNamedAndRemoveUntil(context, path, (_) => false);
            }
          },
          error: (error, stackTrace) {
            if (context.mounted) {
              showErrorSnackbar('Errro ao verificar login');
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/login',
                (_) => false,
              );
            }
          },
        );
      },
    );

    return Scaffold(
      body: Center(
        child: Stack(
          children: [
            Image.asset(
              R.ASSETS_IMAGES_BG_LOGIN_PNG,
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.cover,
            ),
            Container(
              constraints: BoxConstraints.expand(),
              color: Colors.black.withAlpha(170),
            ),
            Center(
              child: Image.asset(
                R.ASSETS_IMAGES_LOGO_PNG,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
