import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:solid_riverpod/views/auth/auth_screen.dart';
import 'package:solid_riverpod/views/home/home_screen.dart';
import 'package:solid_riverpod/views/profile/profile_screen.dart';

import '../views/splash_screen.dart';

part 'app_pages.dart';

final appRouter = Provider<GoRouter>((ref) => AppPages.router);

class AppPages {
  AppPages._();

  static String initialRoute = Routes.SPLASH;

  static final GoRouter router = GoRouter(
    initialLocation: initialRoute,
    routes: [
      GoRoute(
        path: _Paths.HOME,
        name: Routes.HOME,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: _Paths.AUTH,
        name: Routes.AUTH,
        builder: (context, state) => const AuthScreen(),
      ),
      GoRoute(
        path: _Paths.SPLASH,
        name: Routes.SPLASH,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: _Paths.PROFILE,
        name: Routes.PROFILE,
        builder: (context, state) => const ProfileScreen(),
      ),
    ],
  );
}
