import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sp_ispa/core/router.dart';
import 'package:sp_ispa/core/theme.dart';

void main() {
  runApp(const ProviderScope(child: SpIspaApp()));
}

class SpIspaApp extends ConsumerWidget {
  const SpIspaApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final GoRouter router = ref.watch(routerProvider);
    return MaterialApp.router(
      title: 'SP ISPA',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      routerConfig: router,
    );
  }
}
