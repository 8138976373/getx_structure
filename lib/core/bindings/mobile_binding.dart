import 'package:get/get.dart';

import '../../features/auth/controllers/auth_controller.dart';
import '../theme/theme_controller.dart';

class GeneralMobileBinding extends Bindings {
  @override
  void dependencies() {
    // Core
    // Get.put(LanguageController(), permanent: true);
    Get.put(ThemeController(), permanent: true);
    Get.put(AuthController(), permanent: true);

    // Admin & Home
    // Get.put(AdminController(), permanent: true);
    // Get.put(HomeController(), permanent: true);

    // System
    // Get.put(VersionController(), permanent: true);
    // Get.put(SettingsController(), permanent: true);

    // Utilities
    // Get.lazyPut(() => SearchController(), fenix: true);

    // If needed later:
    // Get.lazyPut(() => ConfigController(), fenix: true);
  }
}

class AuthMobileBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(AuthController(), permanent: true);
  }
}
