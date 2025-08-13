import 'package:riverpod/riverpod.dart';

import '../view_model/home_view_model.dart';

final homeProvider =
    AsyncNotifierProvider.autoDispose<MyHomeNotifier, String>(() {
  return MyHomeNotifier();
});
