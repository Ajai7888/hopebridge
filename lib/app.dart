// FILE: lib/app.dart

import 'package:flutter/material.dart';
import 'package:hopebridge/shared/theme/app_theme.dart';
import 'app_router.dart'; // make sure this imports your GoRouter setup

class HopeBridgeApp extends StatelessWidget {
  const HopeBridgeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'HopeBridge',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      routerConfig: appRouter,
    );
  }
}
