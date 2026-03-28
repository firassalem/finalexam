import 'package:get/get.dart';
import '../controllers/halls_controller.dart';
import '../controllers/auth_controller.dart';


class HallsBinding extends Bindings {
  @override
  void dependencies() {

    Get.lazyPut<AuthController>(() => AuthController(), fenix: true);
    Get.lazyPut<HallsController>(() => HallsController());
  }
}
