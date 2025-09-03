// bindings/app_bindings.dart
import 'package:get/get.dart';
import 'package:weather_demo/Controllers/home_controller.dart';

class AppBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => HomeController(), fenix: true);
  }
}