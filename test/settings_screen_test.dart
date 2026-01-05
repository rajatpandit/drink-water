import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:water/models/theme_model.dart';
import 'package:water/screens/settings_screen.dart';

void main() {
  testWidgets('SettingsScreen has basic UI elements', (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => ThemeModel(),
        child: const MaterialApp(home: SettingsScreen()),
      ),
    );

    expect(find.text('Settings'), findsOneWidget);
    // SettingsScreen now has multiple Text widgets, so we check for titles
    expect(find.text('Appearance'), findsOneWidget);
  });
}
