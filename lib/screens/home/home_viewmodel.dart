import 'package:flutter/foundation.dart';
import 'package:taskflow_api/core/api/api_exceptions.dart';
import 'package:taskflow_api/models/user.dart';
import 'package:taskflow_api/services/user_service.dart';

enum ViewState { idle, loading, success, error }

class HomeViewModel extends ChangeNotifier {
  final UserService _userService = UserService();

  List<User> _users = [];
  List<User> get users => _users;

  List<User> _filteredUsers = [];
  List<User> get filteredUsers => _filteredUsers;

  ViewState _state = ViewState.idle;
  ViewState get state => _state;

  String _errorMessage = '';
  String get errorMessage => _errorMessage;

  void _setState(ViewState state) {
    _state = state;
    notifyListeners();
  }

  Future<void> fetchUsers() async {
    _setState(ViewState.loading);
    try {
      final fetchedUsers = await _userService.fetchUsers();
      _users = fetchedUsers;
      _filteredUsers = fetchedUsers;
      _setState(ViewState.success);
    } on ApiException catch (e) {
      _errorMessage = e.toString();
      _setState(ViewState.error);
    } catch (e) {
      _errorMessage = 'An unexpected error occurred: $e';
      _setState(ViewState.error);
    }
  }

  void searchUsers(String query) {
    if (query.isEmpty) {
      _filteredUsers = _users;
    } else {
      final normalizedQuery = query.toLowerCase();
      _filteredUsers = _users.where((user) {
        return user.name.toLowerCase().contains(normalizedQuery) ||
            user.email.toLowerCase().contains(normalizedQuery) ||
            user.username.toLowerCase().contains(normalizedQuery);
      }).toList();
    }
    notifyListeners();
  }
}
