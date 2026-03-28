import 'package:get/get.dart';
import '../models/hall_model.dart';
import '../controllers/auth_controller.dart';


class HallsController extends GetxController {

  final RxList<HallModel> halls = <HallModel>[].obs;

  final RxInt bookedCount = 0.obs;

  @override
  void onInit() {
    super.onInit();
    _loadHalls();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void _loadHalls() {

    halls.assignAll(HallsData.getSampleHalls());
    _updateBookedCount();
  }


  void _updateBookedCount() {

    bookedCount.value = halls.where((hall) => hall.isBooked).length;
  }


  void toggleBooking(String hallId) {

    final authController = Get.find<AuthController>();
    if (authController.checkGuestAndRedirect()) return;


    final index = halls.indexWhere((hall) => hall.id == hallId);
    if (index == -1) return;


    final hall = halls[index];
    halls[index] = hall.copyWith(isBooked: !hall.isBooked);


    _updateBookedCount();


    final isNowBooked = halls[index].isBooked;
    Get.snackbar(
      isNowBooked ? 'تم الحجز' : 'تم الإلغاء',
      isNowBooked
          ? 'تمت إضافة "${hall.name}" للحجوزات'
          : 'تم إلغاء حجز "${hall.name}"',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }

  void goToBookings() {
    final authController = Get.find<AuthController>();
    if (authController.checkGuestAndRedirect()) return;

    Get.toNamed('/bookings');
  }

  List<HallModel> get bookedHalls =>
      halls.where((hall) => hall.isBooked).toList();
}
