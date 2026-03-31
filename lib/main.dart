// import 'package:finscope/providers/opportunity_providers.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// import 'core/app_router.dart';
// import 'core/theme.dart';

// void main() {
//   runApp(const ProviderScope(child: FinScopeApp()));
// }

// class FinScopeApp extends ConsumerWidget {
//   const FinScopeApp({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final router = ref.watch(routerProvider);
//     return MaterialApp.router(
//       title: 'FinScope',
//       debugShowCheckedModeBanner: false,
//       theme: AppTheme.darkTheme,
//       routerConfig: router,
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/app_router.dart';
import 'core/theme.dart';

void main() {
  runApp(const ProviderScope(child: FinScopeApp()));
}

class FinScopeApp extends ConsumerWidget {
  const FinScopeApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'FinScope',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      routerConfig: router,
    );
  }
}
