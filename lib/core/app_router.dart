// import 'package:finscope/screens/learn_detail_screen.dart';
// import 'package:finscope/screens/market_detail_screen.dart';
// import 'package:finscope/screens/notifications_screen.dart';
// import 'package:finscope/screens/profile_detail_screen.dart';
// import 'package:finscope/screens/search_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:go_router/go_router.dart';

// import '../screens/detail_screen.dart';
// import '../screens/main_shell.dart';

// final routerProvider = Provider<GoRouter>((ref) {
//   return
//   GoRouter(
//     initialLocation: '/',
//     routes: [
//       GoRoute(path: '/', builder: (context, state) => const MainShell()),
//       GoRoute(
//         path: '/detail/:id',
//         builder: (context, state) => DetailScreen(
//           opportunityId: int.tryParse(state.pathParameters['id'] ?? '') ?? 0,
//         ),
//       ),
//       GoRoute(
//         path: '/market/:symbol',
//         builder: (context, state) {
//           final symbol = state.pathParameters['symbol'] ?? '';
//           return MarketDetailScreen(symbol: symbol);
//         },
//       ),
//       GoRoute(
//         path: '/learn-detail',
//         builder: (context, state) {
//           final extra = state.extra as Map<String, dynamic>;
//           return LearnDetailScreen(
//             title: extra['title'] ?? '',
//             subtitle: extra['subtitle'] ?? '',
//             description: extra['description'] ?? '',
//             sourceName: extra['sourceName'] ?? '',
//             sourceUrl: extra['sourceUrl'] ?? '',
//           );
//         },
//       ),
//       GoRoute(
//         path: '/search',
//         builder: (context, state) => const SearchScreen(),
//       ),
//       GoRoute(
//         path: '/notifications',
//         builder: (context, state) => const NotificationsScreen(),
//       ),
//       GoRoute(
//         path: '/profile-detail',
//         builder: (context, state) {
//           final extra = state.extra as Map<String, dynamic>;
//           return ProfileDetailScreen(
//             title: extra['title'] ?? '',
//             description: extra['description'] ?? '',
//             icon: extra['icon'] ?? Icons.info_outline,
//           );
//         },
//       ),
//     ],
//   );
// });
import 'package:finscope/screens/reset_password_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../screens/detail_screen.dart';
import '../screens/forgot_password_screen.dart';
import '../screens/learn_detail_screen.dart';
import '../screens/login_screen.dart';
import '../screens/main_shell.dart';
import '../screens/market_detail_screen.dart';
import '../screens/notifications_screen.dart';
import '../screens/profile_detail_screen.dart';
import '../screens/search_screen.dart';
import '../screens/signup_screen.dart';
import '../screens/splash_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/signup',
        builder: (context, state) => const SignupScreen(),
      ),
      GoRoute(
        path: '/forgot-password',
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: '/reset-password/:token',
        builder: (context, state) {
          final token = state.pathParameters['token'] ?? '';
          return ResetPasswordScreen(token: token);
        },
      ),
      GoRoute(
        path: '/app',
        builder: (context, state) => const MainShell(),
      ),
      GoRoute(
        path: '/detail/:id',
        builder: (context, state) => DetailScreen(
          opportunityId: int.tryParse(state.pathParameters['id'] ?? '') ?? 0,
        ),
      ),
      GoRoute(
        path: '/market/:symbol',
        builder: (context, state) {
          final symbol = state.pathParameters['symbol'] ?? '';
          return MarketDetailScreen(symbol: symbol);
        },
      ),
      GoRoute(
        path: '/learn-detail',
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          return LearnDetailScreen(
            title: extra['title'] ?? '',
            subtitle: extra['subtitle'] ?? '',
            description: extra['description'] ?? '',
            sourceName: extra['sourceName'] ?? '',
            sourceUrl: extra['sourceUrl'] ?? '',
          );
        },
      ),
      GoRoute(
        path: '/search',
        builder: (context, state) => const SearchScreen(),
      ),
      GoRoute(
        path: '/notifications',
        builder: (context, state) => const NotificationsScreen(),
      ),
      GoRoute(
        path: '/profile-detail',
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          return ProfileDetailScreen(
            title: extra['title'] ?? '',
            description: extra['description'] ?? '',
            icon: extra['icon'] ?? Icons.info_outline,
          );
        },
      ),
    ],
  );
});
