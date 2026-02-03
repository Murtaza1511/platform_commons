import 'package:get/get.dart';
import 'package:platform_commons/features/users/controllers/users_controller.dart';

class UserBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<UsersController>(() => UsersController());
  }
}