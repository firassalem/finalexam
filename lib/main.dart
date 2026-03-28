import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/theme/app_theme.dart';
import 'core/constants/app_strings.dart';
import 'localization/translation_keys.dart';
import 'routes/app_routes.dart';
import 'services/hive_service.dart';
import 'controllers/settings_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await HiveService.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Final Exam',
      debugShowCheckedModeBanner: false,

      translations: AppTranslations(),
      locale: const Locale('en', 'US'),
      fallbackLocale: const Locale('en', 'US'),

      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.light,

      initialRoute: AppPages.initialRoute,
      getPages: AppPages.pages,


      initialBinding: BindingsBuilder(() {
        Get.put<SettingsController>(SettingsController(), permanent: true);
      }),
    );
  }
}
