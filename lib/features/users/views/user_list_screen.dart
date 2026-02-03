import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:platform_commons/features/users/controllers/users_controller.dart';
import 'package:platform_commons/features/users/views/user_detail_screen.dart';
import 'package:platform_commons/routes/app_routes.dart';

class UserListScreen extends GetView<UsersController> {
  const UserListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(UsersController());
    return Scaffold(
      appBar: AppBar(title: Text("User List Screen")),
      body: Obx(() {
        if (controller.isLoading.value == true) {
          return Center(child: CircularProgressIndicator());
        } else if (controller.errorMessage.value != "") {
          return Center(
            child: Text("Error :- ${controller.errorMessage.value}"),
          );
        }
        return ListView.builder(
          itemCount: controller.users.length,
          itemBuilder: (context, index) {
            final user = controller.users[index];
            return Container(
              decoration: BoxDecoration(
                color: Colors.amber.shade200,
                borderRadius: BorderRadius.circular(16),
              ),
              margin: EdgeInsets.all(10),
              child: ListTile(
                onTap: (){
                  controller.fetchSpecificUser(user.id.toString());
                  Get.toNamed(AppRoutes.userDetails);
                },
                title: Text("${user.firstName} ${user.lastName}"),
              ),
            );
          },
        );
      }),
    );
  }
}
