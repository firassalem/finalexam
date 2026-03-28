import 'package:get/get.dart';
import '../controllers/bookings_controller.dart';
import '../controllers/halls_controller.dart';

class BookingsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HallsController>(() => HallsController(), fenix: true);
    Get.lazyPut<BookingsController>(() => BookingsController());
  }
}
