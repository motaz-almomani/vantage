import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:firebase_core/firebase_core.dart';
import 'core/theme/app_theme.dart';
import 'views/screens/auth_gate.dart';

// Global notifiers for theme and locale
final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(ThemeMode.light);
final ValueNotifier<Locale> localeNotifier = ValueNotifier(const Locale('en'));

void main() async {
  try {
    WidgetsFlutterBinding.ensureInitialized();
    // Initialize Firebase with a try-catch to prevent splash screen hang
    await Firebase.initializeApp();
  } catch (e) {
    debugPrint("Firebase initialization failed: $e");
    // The app will still run, but Firebase features might not work until configured
  }
  runApp(const VantageApp());
}

class VantageApp extends StatelessWidget {
  const VantageApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (_, ThemeMode currentMode, __) {
        return ValueListenableBuilder<Locale>(
          valueListenable: localeNotifier,
          builder: (_, Locale currentLocale, __) {
            return MaterialApp(
              title: 'vantage',
              theme: AppTheme.lightTheme,
              darkTheme: AppTheme.darkTheme,
              themeMode: currentMode,
              locale: currentLocale,
              supportedLocales: const [
                Locale('en'), Locale('ar'), Locale('es'), Locale('fr'),
                Locale('de'), Locale('zh'), Locale('ja'), Locale('ru'),
                Locale('pt'), Locale('hi'),
              ],
              localizationsDelegates: const [
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              home: const AuthGate(),
              debugShowCheckedModeBanner: false,
            );
          },
        );
      },
    );
  }
}
