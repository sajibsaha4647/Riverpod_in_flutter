import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:solid_riverpod/routes/app_routes.dart';

import '../provider/splash_provider.dart';

class SplashScreen extends ConsumerWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final splashNotifier = ref.read(splashProvider.notifier);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      splashNotifier.startSplashTimer(() {
        if (context.mounted) {
          // ✅ Safe check before navigation
          ref.read(appRouter).pushReplacementNamed(Routes.HOME);
        }
      });
    });

    return Scaffold(
      body: Center(
        child: Text("Splash screen"),
      ),
    );
  }
}
