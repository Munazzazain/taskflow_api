import 'package:taskflow_api/core/api/api_client.dart';
import 'package:taskflow_api/core/api/api_constants.dart';
import 'package:taskflow_api/models/user.dart';

class UserService {
  final ApiClient _apiClient;

  UserService({ApiClient? apiClient}) : _apiClient = apiClient ?? ApiClient();

  Future<List<User>> fetchUsers() async {
    final url = ApiConstants.baseUrl + ApiConstants.usersEndpoint;
    final response = await _apiClient.get(url);

    final List<dynamic> userListJson = response as List<dynamic>;
    return userListJson
        .map((userJson) => User.fromJson(userJson as Map<String, dynamic>))
        .toList();
  }
}