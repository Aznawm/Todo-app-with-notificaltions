import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx/controllers/task_controller.dart';
import 'package:getx/controllers/task_data_controller.dart';
import 'package:getx/db/db_helper.dart';
import 'package:getx/screens/home_page.dart';
import 'package:get_storage/get_storage.dart';
import 'controllers/theme_controller.dart';
import 'themes/light_theme.dart';
import 'themes/dark_theme.dart';
import 'services/notification_services.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DBHelper.initDb();
  await GetStorage.init(); // If using GetStorage for themes
  await Get.putAsync(() => NotificationService().init());
  // Initialize notifications

  Get.put(TaskController());
  Get.put(TaskDataController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.put(ThemeController());

    return Obx(() {
      return GetMaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'GetX Theming Demo',

        theme: lightTheme,
        darkTheme: darkTheme,
        themeMode: themeController.isDarkMode.value
            ? ThemeMode.dark
            : ThemeMode.light,
        home: HomePage(),
      );
    });
  }
}
