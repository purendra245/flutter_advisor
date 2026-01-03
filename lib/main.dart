import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';
import 'application/pages/advice/advice_page.dart';
import 'themes.dart';
import 'package:provider/provider.dart';
import 'application/core/services/theme_service.dart';
import 'data/injection.dart' as inje;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await inje.setupInjection();
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeService(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeService>(
      builder: (context, themeService, child) {
        return MaterialApp(
          themeMode: themeService.isDarkModeOn
              ? ThemeMode.dark
              : ThemeMode.light,
          theme: AppThemes.lightTheme,
          darkTheme: AppThemes.darkTheme,
          home: AdvicePageWrapperProvider(),
        );
      },
    );
  }
}

@Preview()
Widget preview() {
  return MultiProvider(
    providers: [ChangeNotifierProvider(create: (context) => ThemeService())],
    child: const MyApp(),
  );
}
