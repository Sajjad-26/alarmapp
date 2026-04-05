import 'package:flutter/material.dart';
import 'package:alarm/alarm.dart';
import 'core/theme/app_theme.dart';
import 'features/alarm/presentation/pages/home_page.dart';
import 'core/services/settings_service.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize alarm package
  await Alarm.init();

  // Initialize settings
  await SettingsService().init();

  runApp(const AlarmHelloWorldApp());
}

class AlarmHelloWorldApp extends StatelessWidget {
  const AlarmHelloWorldApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Alarm - Hello World',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      navigatorKey: navigatorKey,
      darkTheme: AppTheme.darkTheme,
      home: const HomePage(),
    );
  }
}
