import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:water/models/theme_model.dart';
import 'package:water/models/water_tracker.dart';
import 'package:water/screens/settings_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('SettingsScreen has basic UI elements', (WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => ThemeModel()),
          ChangeNotifierProvider(create: (_) => WaterTracker()),
        ],
        child: const MaterialApp(home: SettingsScreen()),
      ),
    );

    expect(find.text('Settings'), findsOneWidget);
    expect(find.text('Daily Goal'), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);
    
    // Scroll to see bottom elements
    await tester.drag(find.byType(ListView), const Offset(0, -500));
    await tester.pump();

    expect(find.text('Reminders'), findsOneWidget);
    expect(find.text('Danger Zone'), findsOneWidget);
    expect(find.byType(SwitchListTile), findsOneWidget);
  });
}