import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'config/router.dart';
import 'config/theme.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp();

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'InsureClaim',
      theme: AppTheme.lightTheme(context),
      routerConfig: appRouter,
      debugShowCheckedModeBanner: false,
    );
  }
}
