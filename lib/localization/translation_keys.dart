import 'package:get/get.dart';
import 'ar_AR.dart';
import 'en_US.dart';


class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        'ar_AR': ArabicTranslations.messages,
        'en_US': EnglishTranslations.messages,
      };
}
