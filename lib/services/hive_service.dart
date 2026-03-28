import 'package:hive_flutter/hive_flutter.dart';
import '../models/hall_model.dart';
import '../models/user_model.dart';
import '../core/constants/app_strings.dart';


class HiveService {
  HiveService._();
  static final HiveService instance = HiveService._();


  static Future<void> init() async {

    await Hive.initFlutter();

    Hive.registerAdapter(UserModelAdapter());
    Hive.registerAdapter(HallModelAdapter());

    await Hive.openBox<UserModel>(AppConstants.usersBox);
    await Hive.openBox(AppConstants.settingsBox);

    await _seedDefaultUser();
  }


  static Future<void> _seedDefaultUser() async {
    final box = Hive.box<UserModel>(AppConstants.usersBox);

    if (box.isEmpty) {
      await box.add(
        UserModel(
          username: AppConstants.defaultUsername,
          password: AppConstants.defaultPassword,
          phone: '59404040',
        ),
      );

    }
  }


  UserModel? validateLogin(String username, String password) {
    final box = Hive.box<UserModel>(AppConstants.usersBox);

    try {
      return box.values.firstWhere(
        (user) => user.username == username && user.password == password,
      );
    } catch (e) {
      return null;
    }
  }

  Future<void> saveSetting(String key, dynamic value) async {
    final box = Hive.box(AppConstants.settingsBox);
    await box.put(key, value);
  }

  T? getSetting<T>(String key, {T? defaultValue}) {
    final box = Hive.box(AppConstants.settingsBox);
    return box.get(key, defaultValue: defaultValue) as T?;
  }

  static Future<void> close() async {
    await Hive.close();
  }
}
