import 'package:platform_commons/core/network/api_client.dart';

import '../models/user_model.dart';

class UsersService {
  final ApiClient apiClient = ApiClient();
  Future<List<UserModel>> fetchUsersList()async {
    final response = await  apiClient.getRequest("/users");
    final List users = response.data["users"];
return users.map((json)=> UserModel.fromJson(json)).toList();
  }
  Future<UserModel> fetchSpecificUser(String id)async{
    final response = await apiClient.getRequest("/users/$id");
    print("response.data => ${response.data}");
    final userRaw = response.data;
    final UserModel user = UserModel.fromJson(userRaw);
    print('User => ${user.lastName}');

    return user;
  }
}