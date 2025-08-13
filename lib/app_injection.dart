import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:solid_riverpod/provider/home_provider.dart';
import 'package:solid_riverpod/provider/splash_provider.dart';

// final bootstrapProvider = Provider<void>((ref) {
//   // Watch all providers you want to initialize
//   ref.watch(splashProvider);
//   ref.watch(homeProvider);
//
//   // If needed, call init methods for providers
//   ref.read(splashProvider.notifier).startSplashTimer(() {});
//   // ref.read(settingsProvider.notifier).loadSettings();
//   // ref.read(anotherProvider.notifier).initialize();
//
//   // Nothing returned; just triggers auto initialization
// });

final bootstrapProvider = FutureProvider<void>((ref) async {
  await Future.delayed(Duration.zero); // let other providers init
  ref.watch(splashProvider);
  ref.watch(homeProvider);
  ref.read(splashProvider.notifier).startSplashTimer(() {});
});
