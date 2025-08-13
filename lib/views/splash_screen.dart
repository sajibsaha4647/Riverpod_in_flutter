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
          // ref.read(appRouter).pushReplacementNamed(Routes.HOME);
        }
      });
    });

    final _formKey = GlobalKey<FormState>();

    return Scaffold(
      body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text("Splash screen"),
            Consumer(
              builder: (context, ref, child) {
                final splashData = ref.watch(splashProvider);
                final splashDataRead = ref.read(splashProvider.notifier);

                return Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: splashData.splashName,
                        decoration: const InputDecoration(
                          labelText: 'Name',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.person),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your name';
                          }
                          if (value.length < 3) {
                            return 'Name must be at least 3 characters long';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      // Elevated Button
                      ElevatedButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            debugPrint(
                                "✅ Name entered: ${splashData.splashName?.text}");
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text("Form submitted successfully")),
                            );

                            splashDataRead.startSplashTimer(() {
                              ref
                                  .read(appRouter)
                                  .pushReplacementNamed(Routes.HOME);
                            });
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 24, vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text(
                          "Submit",
                          style: TextStyle(fontSize: 16, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                );
              },
            )
          ]),
    );
  }
}
