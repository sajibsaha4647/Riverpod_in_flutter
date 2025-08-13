import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:solid_riverpod/utils/app_packages.dart';

class MyHomeNotifier extends AutoDisposeAsyncNotifier<String> {
  @override
  Future<String> build() async {
    // build() is like initial state loading
    printLog("checking its called or not");
    return fetchDataFromApi();
  }

  Future<String> fetchDataFromApi() async {
    await Future.delayed(Duration(seconds: 2)); // simulate API call
    return "Hello from API";
  }

  Future<void> refreshData() async {
    state = const AsyncValue.loading(); // show loading
    try {
      final result = await fetchDataFromApi();
      state = AsyncValue.data(result); // success
    } catch (e, st) {
      state = AsyncValue.error(e, st); // error
    }
  }
}
