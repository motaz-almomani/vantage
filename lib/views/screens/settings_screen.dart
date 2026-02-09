import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/localization/app_translations.dart';
import '../../main.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    bool isDarkMode = themeNotifier.value == ThemeMode.dark;
    String currentLangCode = localeNotifier.value.languageCode;

    // Mapping language codes to their display names
    final Map<String, String> languages = {
      'en': 'English',
      'ar': 'العربية',
      'es': 'Español',
      'fr': 'Français',
      'de': 'Deutsch',
      'zh': '中文',
      'ja': '日本語',
      'ru': 'Русский',
      'pt': 'Português',
      'hi': 'हिन्दी',
    };

    return Scaffold(
      appBar: AppBar(
        title: Text(AppTranslations.translate(context, 'settings')),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppTranslations.translate(context, 'appearance'),
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppTheme.darkBrown,
              ),
            ),
            const SizedBox(height: 10),
            ListTile(
              leading: Icon(
                isDarkMode ? Icons.dark_mode : Icons.light_mode,
                color: AppTheme.gold,
              ),
              title: Text(AppTranslations.translate(context, 'dark_mode')),
              trailing: Switch(
                value: isDarkMode,
                activeColor: AppTheme.gold,
                onChanged: (value) {
                  setState(() {
                    themeNotifier.value = value ? ThemeMode.dark : ThemeMode.light;
                  });
                },
              ),
            ),
            const Divider(),
            const SizedBox(height: 20),
            Text(
              AppTranslations.translate(context, 'language'),
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppTheme.darkBrown,
              ),
            ),
            const SizedBox(height: 10),
            ListTile(
              leading: const Icon(Icons.language, color: AppTheme.gold),
              title: Text(AppTranslations.translate(context, 'select_language')),
              trailing: DropdownButton<String>(
                value: currentLangCode,
                underline: const SizedBox(),
                onChanged: (String? newValue) {
                  if (newValue != null) {
                    setState(() {
                      localeNotifier.value = Locale(newValue);
                    });
                  }
                },
                items: languages.entries.map((entry) {
                  return DropdownMenuItem<String>(
                    value: entry.key,
                    child: Text(entry.value),
                  );
                }).toList(),
              ),
            ),
            const Divider(),
          ],
        ),
      ),
    );
  }
}
