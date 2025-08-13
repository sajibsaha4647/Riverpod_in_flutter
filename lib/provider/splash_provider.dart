import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:solid_riverpod/model/request_model/splash_request_model.dart';

import '../view_model/splash_view_model.dart';

final splashProvider =
    StateNotifierProvider.autoDispose<SplashProvider, SplashData>((ref) {
  return SplashProvider();
});
