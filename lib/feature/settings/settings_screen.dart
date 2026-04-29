import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../about_company/about_company_screen.dart';


class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  ThemeMode _themeModeFromString(String? value) {
    switch (value) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      case 'system':
      default:
        return ThemeMode.system;
    }
  }

  Future<void> _saveThemeMode(ThemeMode mode) async {
    final box = Hive.box('appSettings');

    switch (mode) {
      case ThemeMode.light:
        await box.put('themeMode', 'light');
        break;
      case ThemeMode.dark:
        await box.put('themeMode', 'dark');
        break;
      case ThemeMode.system:
        await box.put('themeMode', 'system');
        break;
    }
  }

  Widget _buildThemeTile({
    required BuildContext context,
    required String title,
    required String subtitle,
    required IconData icon,
    required ThemeMode mode,
    required ThemeMode selectedMode,
  }) {
    final isSelected = selectedMode == mode;

    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () => _saveThemeMode(mode),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          color: isSelected
              ? Theme.of(context).colorScheme.primary.withOpacity(0.08)
              : Theme.of(context).cardColor,
          border: Border.all(
            color: isSelected
                ? Theme.of(context).colorScheme.primary
                : Colors.grey.withOpacity(0.25),
            width: 1.2,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, size: 24),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 13,
                      color: Theme.of(context).textTheme.bodySmall?.color,
                    ),
                  ),
                ],
              ),
            ),
            Radio<ThemeMode>(
              value: mode,
              groupValue: selectedMode,
              onChanged: (value) {
                if (value != null) {
                  _saveThemeMode(value);
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final settingsBox = Hive.box('appSettings');

    return ValueListenableBuilder<Box>(
      valueListenable: settingsBox.listenable(keys: ['themeMode']),
      builder: (context, box, _) {
        final selectedMode =
        _themeModeFromString(box.get('themeMode') as String?);

        return Scaffold(
          appBar: AppBar(
            title: const Text('Settings'),
          ),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: ListView(
                children: [
                  const Text(
                    'Appearance',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 14),
                  _buildThemeTile(
                    context: context,
                    title: 'Light mode',
                    subtitle: 'Use a bright clean look',
                    icon: Icons.light_mode_outlined,
                    mode: ThemeMode.light,
                    selectedMode: selectedMode,
                  ),
                  const SizedBox(height: 12),
                  _buildThemeTile(
                    context: context,
                    title: 'Dark mode',
                    subtitle: 'Use a darker comfortable look',
                    icon: Icons.dark_mode_outlined,
                    mode: ThemeMode.dark,
                    selectedMode: selectedMode,
                  ),
                  const SizedBox(height: 12),
                  _buildThemeTile(
                    context: context,
                    title: 'System mode',
                    subtitle: 'Follow device theme',
                    icon: Icons.phone_android_outlined,
                    mode: ThemeMode.system,
                    selectedMode: selectedMode,
                  ),
                  const SizedBox(height: 28),
                  const Text(
                    'Company',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 14),
                  InkWell(
                    borderRadius: BorderRadius.circular(18),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const AboutCompanyScreen(),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: Colors.grey.withOpacity(0.25),
                        ),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.business_outlined),
                          SizedBox(width: 14),
                          Expanded(
                            child: Text(
                              'About our company',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          Icon(Icons.arrow_forward_ios, size: 16),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}