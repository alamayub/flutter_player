import 'dart:developer' as console show log;

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show
        AsyncValueX,
        ConsumerWidget,
        HookConsumerWidget,
        ProviderScope,
        WidgetRef;

import 'config/theme.dart' show Themes;
import 'providers/global_provider.dart' show appStartupProvider;
import 'screens/wrapper.dart';
import 'widgets/generic/loader_widget.dart';
import 'widgets/generic/startup_widget.dart';

void main() async {
  console.log('App started successfully!');
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: AppStartupWidget()));
}

class AppStartupWidget extends ConsumerWidget {
  const AppStartupWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      title: 'BOOK',
      debugShowCheckedModeBanner: false,
      theme: Themes.light,
      home: const MyApp(),
    );
  }
}

class MyApp extends HookConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appStartup = ref.watch(appStartupProvider);
    return appStartup.when(
      data: (_) => const Wrapper(),
      loading:
          () => StartupWidget(
            widget: Center(child: LoaderWidget(color: Colors.white)),
          ),
      error:
          (error, stack) => StartupWidget(
            widget: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(error.toString(), textAlign: TextAlign.center),
                  const SizedBox(height: 4),
                  SizedBox(
                    height: 36,
                    width: 100,
                    child: ElevatedButton(
                      onPressed: () => ref.refresh(appStartupProvider),
                      child: Text('Retry'),
                    ),
                  ),
                ],
              ),
            ),
          ),
    );
  }
}
