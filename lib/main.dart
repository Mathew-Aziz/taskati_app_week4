import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:taskati_app_week4/core/utils/colors.dart';
import 'package:taskati_app_week4/features/home/screen/home_screen.dart';
import 'package:taskati_app_week4/features/intro/splash_screen.dart';
import 'package:taskati_app_week4/features/upload/upload_screen.dart';

import 'core/services/local_helper.dart';
import 'core/utils/app_themes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await LocalHelper.init();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: LocalHelper.userBox.listenable(),
      builder: (BuildContext context, value, Widget? child) {
        bool isDark = LocalHelper.getData(LocalHelper.kIsDark) ?? false;
        return MaterialApp(
          themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
          theme: AppThemes.lightTheme,
          darkTheme: AppThemes.darkTheme,
          home: SplashScreen(),
          debugShowCheckedModeBanner: false,
        );
      },
    );
  }
}
