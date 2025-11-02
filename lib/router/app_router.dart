import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:spa_project/router/main_screen.dart';
import 'package:spa_project/screen/home_screen/home_screen.dart';
import 'package:spa_project/screen/profile_screen/profile_screen.dart';
import 'package:spa_project/screen/qr_screen/qr_screen.dart';
import 'package:spa_project/screen/reservation_screen/reservation_screen.dart';
import 'package:spa_project/screen/subscription_screen/subscription_screen.dart';
import 'package:spa_project/screen/service_detail_screen.dart';


final appRouter = GoRouter(
  initialLocation: '/home',
  routes: [
    GoRoute(
      path: '/service-detail',
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>;
        return ServiceDetailScreen(
          title: extra['title'] as String,
          icon: extra['icon'] as String,
          cardColor: extra['cardColor'] as Color,
        );
      },
    ),
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return MainScreen(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/home',
              pageBuilder: (context, state) => const NoTransitionPage(
                child: HomeScreen(),
              ),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/subscription',
              pageBuilder: (context, state) => const NoTransitionPage(
                child: SubscriptionScreen(),
              ),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/qr',
              pageBuilder: (context, state) => const NoTransitionPage(
                child: QrScreen(),
              ),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/reservation',
              pageBuilder: (context, state) => const NoTransitionPage(
                child: ReservationScreen(),
              ),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/profile',
              pageBuilder: (context, state) => const NoTransitionPage(
                child: ProfileScreen(),
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);
