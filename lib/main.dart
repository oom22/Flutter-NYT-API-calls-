import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:news_project/features/navigation/screen/navigation_screen.dart';

import 'network/services/setup.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  setup();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  static _MyAppState? of(BuildContext context) =>
      context.findAncestorStateOfType<_MyAppState>();

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isLightTheme = true;
  void toggleTheme() {
    setState(() {
      isLightTheme = !isLightTheme;
    });
  }
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppSetupThem.light,
      darkTheme: AppSetupThem.dark,
      themeMode: isLightTheme ? ThemeMode.light : ThemeMode.dark,
      home: Scaffold(body: NavigationScreenState()),
    );
  }
}
