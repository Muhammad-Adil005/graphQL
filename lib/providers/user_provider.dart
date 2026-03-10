import 'package:flutter/material.dart';

import '../models/user_model.dart';
import '../services/user_service.dart';

class UserProvider extends ChangeNotifier {
  final UserService _service = UserService();

  List<UserModel> users = [];
  bool isLoading = false;

  UserProvider() {
    getUsers();
  }

  Future<void> getUsers() async {
    isLoading = true;
    notifyListeners();

    users = await _service.fetchUsers();
    debugPrint('users inside userProvider : $users');

    isLoading = false;
    notifyListeners();
  }
}
