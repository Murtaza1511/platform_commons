import 'package:get/get.dart';
import 'package:platform_commons/features/users/data/users_service.dart';
import 'package:platform_commons/features/users/models/user_model.dart';

class UsersController extends GetxController {
  final UsersService service = UsersService();

  RxList<UserModel> users = <UserModel>[].obs;
  UserModel selectedUser = UserModel();
  RxBool isLoading = false.obs;
  RxString errorMessage = "".obs;

  @override
  void onInit() {
    fetchUserListData();
    super.onInit();
  }

  void fetchUserListData() async {
    try {
      isLoading.value = true;
      final result = await service.fetchUsersList();
      users.assignAll(result);
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  void fetchSpecificUser(String id) async {
    try {
      isLoading.value = true;
      final result = await service.fetchSpecificUser(id);
      print("Result => $result");
      selectedUser = result;
      print("selectUser => ${selectedUser.toString()}");
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }
}
