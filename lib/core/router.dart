import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sp_ispa/core/responsive.dart';
import 'package:sp_ispa/providers/app_providers.dart';
import 'package:sp_ispa/screens/about.dart';
import 'package:sp_ispa/screens/consultation.dart';
import 'package:sp_ispa/screens/home.dart';
import 'package:sp_ispa/screens/result.dart';
import 'package:sp_ispa/screens/web.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    redirect: (BuildContext context, GoRouterState state) {
      if (state.matchedLocation == '/hasil' &&
          ref.read(resultProvider) == null) {
        return '/konsultasi';
      }
      return null;
    },
    routes: <RouteBase>[
      GoRoute(
        path: '/',
        builder: (BuildContext context, GoRouterState state) => const Responsive(
          mobile: HomeScreen(),
          web: WebHomeScreen(),
        ),
      ),
      // Alias agar tautan/menu lama "/beranda" tetap bekerja.
      GoRoute(
        path: '/beranda',
        builder: (BuildContext context, GoRouterState state) => const Responsive(
          mobile: HomeScreen(),
          web: WebHomeScreen(),
        ),
      ),
      GoRoute(
        path: '/konsultasi',
        builder: (BuildContext context, GoRouterState state) => const Responsive(
          mobile: ConsultationScreen(),
          web: WebConsultationScreen(),
        ),
      ),
      GoRoute(
        path: '/hasil',
        builder: (BuildContext context, GoRouterState state) => const Responsive(
          mobile: ResultScreen(),
          web: WebConsultationScreen(),
        ),
      ),
      GoRoute(
        path: '/tentang',
        builder: (BuildContext context, GoRouterState state) => const Responsive(
          mobile: AboutScreen(),
          web: WebAboutScreen(),
        ),
      ),
      GoRoute(
        path: '/masuk',
        builder: (BuildContext context, GoRouterState state) =>
            const LoginPlaceholderScreen(),
      ),
    ],
    errorBuilder: (BuildContext context, GoRouterState state) => Scaffold(
      body: Center(
        child: Text('Halaman tidak ditemukan.', style: TextStyle(color: Colors.black)),
      ),
    ),
  );
});
