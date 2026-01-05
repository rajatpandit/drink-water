import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:water/models/theme_model.dart';
import 'package:water/models/water_tracker.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late TextEditingController _goalController;

  @override
  void initState() {
    super.initState();
    final tracker = context.read<WaterTracker>();
    _goalController = TextEditingController(text: tracker.dailyGoal.toString());
  }

  @override
  void dispose() {
    _goalController.dispose();
    super.dispose();
  }

  void _updateGoal(WaterTracker tracker) {
    final newGoal = int.tryParse(_goalController.text);
    if (newGoal != null && newGoal > 0) {
      tracker.setDailyGoal(newGoal);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Daily goal updated!')),
      );
    }
  }

  void _resetData(WaterTracker tracker) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset All Data?'),
        content: const Text('This will clear your intake, streak, and goal. This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Reset'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await tracker.resetIntake();
      await tracker.setStreakCount(0);
      await tracker.setDailyGoal(8);
      await tracker.setRemindersEnabled(true);
      _goalController.text = '8';
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Data reset successful.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeModel = context.watch<ThemeModel>();
    final tracker = context.watch<WaterTracker>();

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Daily Goal Card
          _buildSettingsCard(
            context,
            title: 'Daily Goal',
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _goalController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Glasses per day',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                ElevatedButton(
                  onPressed: () => _updateGoal(tracker),
                  child: const Text('Update'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Reminders Card
          _buildSettingsCard(
            context,
            title: 'Reminders',
            child: SwitchListTile(
              title: const Text('Daily Hydration Reminders'),
              value: tracker.remindersEnabled,
              onChanged: (value) => tracker.setRemindersEnabled(value),
            ),
          ),
          const SizedBox(height: 16),

          // Appearance Card
          _buildSettingsCard(
            context,
            title: 'Appearance',
            child: Column(
              children: [
                RadioListTile<ThemeMode>(
                  title: const Text('System Default'),
                  value: ThemeMode.system,
                  groupValue: themeModel.themeMode,
                  onChanged: (value) => themeModel.setThemeMode(value!),
                ),
                RadioListTile<ThemeMode>(
                  title: const Text('Light Mode'),
                  value: ThemeMode.light,
                  groupValue: themeModel.themeMode,
                  onChanged: (value) => themeModel.setThemeMode(value!),
                ),
                RadioListTile<ThemeMode>(
                  title: const Text('Dark Mode'),
                  value: ThemeMode.dark,
                  groupValue: themeModel.themeMode,
                  onChanged: (value) => themeModel.setThemeMode(value!),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Danger Zone Card
          _buildSettingsCard(
            context,
            title: 'Danger Zone',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                OutlinedButton.icon(
                  onPressed: () => _resetData(tracker),
                  icon: const Icon(Icons.delete_forever, color: Colors.red),
                  label: const Text('Reset All Data', style: TextStyle(color: Colors.red)),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.red),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            key: const Key('back_to_tracking_button'),
            onPressed: () => context.go('/'),
            child: const Text('Back to Tracking'),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsCard(BuildContext context, {required String title, required Widget child}) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            child,
          ],
        ),
      ),
    );
  }
}
