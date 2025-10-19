import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:occi_travel_app/presentation/screens/auth/login_screen.dart';
import 'package:occi_travel_app/presentation/screens/auth/register_screen.dart';
import 'package:occi_travel_app/presentation/screens/home/home_screen.dart';

final GoRouter appRouter = GoRouter(
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) {
        return const LoginScreen();
      },
      routes: <RouteBase>[
        GoRoute(
          path: 'register',
          builder: (BuildContext context, GoRouterState state) {
            return const RegisterScreen();
          },
        ),
        GoRoute(
          path: 'home',
          builder: (BuildContext context, GoRouterState state) {
            return const HomeScreen();
          },
        ),
      ],
    ),
  ],
);