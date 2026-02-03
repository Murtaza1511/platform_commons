import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:platform_commons/features/users/controllers/users_controller.dart';

class UserDetailScreen extends GetView<UsersController> {
  const UserDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("User Details Screen")),
      body: Obx(() {
        if (controller.isLoading.value == true) {
          return Center(child: CircularProgressIndicator());
        } else if (controller.errorMessage.value != "") {
          return Center(
            child: Text("Error :- ${controller.errorMessage.value}"),
          );
        }
        return Center(
          child: Text(
            "Name : ${controller.selectedUser?.firstName} ${controller.selectedUser?.lastName}",
          ),
        );
      }),
    );
  }
}
