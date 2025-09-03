// routes/app_pages.dart
import 'package:get/get.dart';
import 'package:weather_demo/Screens/home_page.dart';

import 'routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.home,
      page: () => const HomePage(),
    ),
  ];
}