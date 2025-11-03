import 'package:get/get.dart';

import '../../features/auth/controllers/auth_controller.dart';

class AuthWebBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(AuthController(), permanent: true);
  }
}
