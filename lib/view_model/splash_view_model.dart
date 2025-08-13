import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:solid_riverpod/model/request_model/splash_request_model.dart';

class SplashProvider extends StateNotifier<SplashData> {
  SplashProvider() : super(SplashData.initial());

  @override
  void dispose() {
    state.splashName?.dispose(); // Dispose TextEditingController
    super.dispose();
  }

  void startSplashTimer(void Function() onTimeout) {
    // Future.delayed(const Duration(seconds: 3), () {
    state = state.copyWith(isFinished: true); // Indicate timer done (optional)
    onTimeout(); // Call navigation or other logic
    // });
  }
}
