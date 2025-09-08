// lib/main.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'core/theme.dart';
import 'pages/home_page.dart';
import 'pages/today_quote_page.dart';
import 'pages/ranking_page.dart';
import 'providers/app_state.dart';

final _router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomePage(),
      routes: [
        GoRoute(
          path: 'today',
          builder: (context, state) => const TodayQuotePage(),
        ),
        GoRoute(
          path: 'ranking',
          builder: (context, state) => const RankingPage(),
        ),
      ],
    ),
  ],
);

void main() {
  runApp(const ProviderScope(child: WaiseApp()));
}

class WaiseApp extends ConsumerWidget {
  const WaiseApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: 'Waise',
      theme: buildTheme(),
      routerConfig: _router,
    );
  }
}
