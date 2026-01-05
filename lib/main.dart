import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:water/models/theme_model.dart';
import 'package:water/models/water_tracker.dart';
import 'package:water/screens/main_screen.dart';
import 'package:water/screens/settings_screen.dart';
import 'package:water/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final waterTracker = WaterTracker();
  await waterTracker.loadSettings();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: waterTracker),
        ChangeNotifierProvider(create: (_) => ThemeModel()),
      ],
      child: const MainApp(),
    ),
  );
}

final GoRouter _router = GoRouter(
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) {
        return const MainScreen();
      },
      routes: <RouteBase>[
        GoRoute(
          path: 'settings',
          builder: (BuildContext context, GoRouterState state) {
            return const SettingsScreen();
          },
        ),
      ],
    ),
  ],
);

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeModel = context.watch<ThemeModel>();
    return MaterialApp.router(
      title: 'Water Tracker',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeModel.themeMode,
      routerConfig: _router,
    );
  }
}
