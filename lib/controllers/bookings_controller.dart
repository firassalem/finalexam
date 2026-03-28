import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/hall_model.dart';
import '../controllers/halls_controller.dart';
import '../core/constants/app_strings.dart';


class BookingsController extends GetxController {
  final TextEditingController couponController = TextEditingController();
  final TextEditingController editNameController = TextEditingController();



  final RxDouble discountPercent = 0.0.obs;


  final RxBool couponApplied = false.obs;


  final RxDouble totalPrice = 0.0.obs;


  @override
  void onInit() {
    super.onInit();
    _calculateTotal();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    couponController.dispose();
    editNameController.dispose();
    super.onClose();
  }


  List<HallModel> get bookings {
    final hallsController = Get.find<HallsController>();
    return hallsController.halls.where((hall) => hall.isBooked).toList();
  }


  int get bookingsCount => bookings.length;


  void removeBooking(String hallId) {
    Get.dialog(
      AlertDialog(
        title: const Text('تأكيد الحذف'),
        content: Text('delete_confirm'.tr),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text('cancel'.tr),
          ),
          TextButton(
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            onPressed: () {
              Get.back();
              _deleteBooking(hallId);
            },
            child: Text('delete'.tr),
          ),
        ],
      ),
    );
  }

  void _deleteBooking(String hallId) {
    final hallsController = Get.find<HallsController>();
    final index = hallsController.halls.indexWhere((h) => h.id == hallId);
    if (index != -1) {
      final hall = hallsController.halls[index];
      hallsController.halls[index] = hall.copyWith(isBooked: false);
      hallsController.bookedCount.value =
          hallsController.halls.where((h) => h.isBooked).length;
    }
    _calculateTotal();

    update();
  }


  void editBooking(HallModel hall) {
    editNameController.text = hall.name;

    Get.dialog(
      AlertDialog(
        title: Text('edit_booking'.tr),
        content: TextField(
          controller: editNameController,
          decoration: InputDecoration(
            labelText: 'اسم القاعة',
            border: const OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text('cancel'.tr),
          ),
          ElevatedButton(
            onPressed: () {
              _saveEdit(hall.id, editNameController.text.trim());
              Get.back();
            },
            child: Text('save'.tr),
          ),
        ],
      ),
    );
  }

  void _saveEdit(String hallId, String newName) {
    if (newName.isEmpty) return;
    final hallsController = Get.find<HallsController>();
    final index = hallsController.halls.indexWhere((h) => h.id == hallId);
    if (index != -1) {
      final hall = hallsController.halls[index];
      hallsController.halls[index] = hall.copyWith(name: newName);
    }
    update();
  }


  void applyCoupon() {
    final code = couponController.text.trim().toUpperCase();

    double discount = 0.0;
    switch (code) {
      case AppConstants.couponA:
        discount = AppConstants.discountA;
        break;
      case AppConstants.couponB:
        discount = AppConstants.discountB;
        break;
      case AppConstants.couponC:
        discount = AppConstants.discountC;
        break;
      default:

        Get.snackbar(
          '',
          'invalid_coupon'.tr,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        discountPercent.value = 0.0;
        couponApplied.value = false;
        _calculateTotal();
        return;
    }


    discountPercent.value = discount;
    couponApplied.value = true;
    _calculateTotal();

    Get.snackbar(
      ' كوبون صالح!',
      'coupon_applied'.trParams({'discount': '${(discount * 100).toInt()}'}),
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );
  }


  void _calculateTotal() {
    final subtotal = bookings.length * AppConstants.hallPrice;
    final discount = subtotal * discountPercent.value;
    totalPrice.value = subtotal - discount;
    update();
  }

  double get originalTotal => bookings.length * AppConstants.hallPrice;
}
