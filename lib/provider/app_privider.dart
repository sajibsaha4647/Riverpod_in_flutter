import 'package:flutter_riverpod/flutter_riverpod.dart';

class AppProvider {}

final countProvider = StateProvider.autoDispose((ref) => 0);
