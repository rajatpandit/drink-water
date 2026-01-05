import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:water/models/water_tracker.dart';
import 'package:water/screens/main_screen.dart';
import 'package:water/screens/settings_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:water/models/theme_model.dart';

void main() {
  group('App Navigation Tests', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    GoRouter createRouter() => GoRouter(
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

    testWidgets('MainApp builds and shows MainScreen initially', (WidgetTester tester) async {
      final router = createRouter();
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider(create: (_) => WaterTracker()),
            ChangeNotifierProvider(create: (_) => ThemeModel()),
          ],
          child: MaterialApp.router(
            routerConfig: router,
          ),
        ),
      );
      await tester.pump(const Duration(seconds: 1));

      expect(find.text('Water Tracker'), findsOneWidget);
      expect(find.byType(MainScreen), findsOneWidget);
      expect(find.byType(SettingsScreen), findsNothing);
    });

    testWidgets('Can navigate from MainScreen to SettingsScreen', (WidgetTester tester) async {
      final router = createRouter();
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider(create: (_) => WaterTracker()),
            ChangeNotifierProvider(create: (_) => ThemeModel()),
          ],
          child: MaterialApp.router(
            routerConfig: router,
          ),
        ),
      );
      await tester.pump(const Duration(seconds: 1));

      expect(find.byKey(const Key('settings_button')), findsOneWidget);
      await tester.tap(find.byKey(const Key('settings_button')));
      await tester.pump(const Duration(seconds: 1));
      await tester.pump(const Duration(seconds: 1));

      expect(find.byType(SettingsScreen), findsOneWidget);
    });

    testWidgets('Can navigate from SettingsScreen back to MainScreen', (WidgetTester tester) async {
      final router = createRouter();
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider(create: (_) => WaterTracker()),
            ChangeNotifierProvider(create: (_) => ThemeModel()),
          ],
          child: MaterialApp.router(
            routerConfig: router,
          ),
        ),
      );
      await tester.pump(const Duration(seconds: 1));

      // Navigate to SettingsScreen first
      await tester.tap(find.byKey(const Key('settings_button')));
      await tester.pump(const Duration(seconds: 1));
      await tester.pump(const Duration(seconds: 1));

      expect(find.byType(SettingsScreen), findsOneWidget);

      await tester.tap(find.text('Go to Main'));
      await tester.pump(const Duration(seconds: 1));
      await tester.pump(const Duration(seconds: 1));

      expect(find.byType(MainScreen), findsOneWidget);
    });
  });
}