import 'package:get/get.dart';
import '../views/login/login_view.dart';
import '../views/halls/halls_view.dart';
import '../views/bookings/bookings_view.dart';
import '../bindings/auth_binding.dart';
import '../bindings/halls_binding.dart';
import '../bindings/bookings_binding.dart';

class AppRoutes {
  AppRoutes._();

  static const String login = '/login';
  static const String halls = '/halls';
  static const String bookings = '/bookings';
}


class AppPages {
  AppPages._();

  static const String initialRoute = AppRoutes.login;

  static final List<GetPage> pages = [
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
      binding: AuthBinding(),
    ),

    GetPage(
      name: AppRoutes.halls,
      page: () => const HallsView(),
      binding: HallsBinding(),
    ),

    GetPage(
      name: AppRoutes.bookings,
      page: () => const BookingsView(),
      binding: BookingsBinding(),
    ),
  ];
}
