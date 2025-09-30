import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:unity_apps/ui/pages/promt_page.dart';
import 'package:unity_apps/ui/pages/result_page.dart';

final GoRouter router = GoRouter(
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) {
        return const PromtPage();
      },
      routes: <RouteBase>[
        GoRoute(
          path: 'result',
          builder: (BuildContext context, GoRouterState state) {
            return const ResultPage();
          },
        ),
      ],
    ),
  ],
);