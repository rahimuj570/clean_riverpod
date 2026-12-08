import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/notices/presentation/screens/notices_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      name: 'notices',
      builder: (BuildContext context, GoRouterState state) {
        return const NoticesScreen();
      },
    ),
  ],
);
