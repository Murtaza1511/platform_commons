import 'package:get/get.dart';
import 'package:platform_commons/features/users/bindings/user_binding.dart';
import 'package:platform_commons/features/users/views/user_detail_screen.dart';
import 'package:platform_commons/features/users/views/user_list_screen.dart';

import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(name: AppRoutes.userList, page: ()=> UserListScreen(),binding: UserBinding()),
    GetPage(name: AppRoutes.userDetails, page: ()=> UserDetailScreen(),binding: UserBinding()),
  ];
}