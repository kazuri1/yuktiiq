import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:financial_app/core/theme/app_theme.dart';
import 'package:financial_app/presentation/pages/dashboard_page.dart';
import 'package:financial_app/core/services/sms_service.dart';

void main() {
  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Initialize SMS service and request permissions
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(smsServiceProvider).requestPermissions();
    });

    return MaterialApp(
      title: 'Financial Tracker',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark,
      home: const DashboardPage(),
    );
  }
}
