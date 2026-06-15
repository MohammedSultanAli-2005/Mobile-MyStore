import 'package:final_project/Models/sherd.dart';
import 'package:flutter/material.dart';

class UserProvider extends ChangeNotifier {
  String? name;
  String? email;
  String? password;

  bool get isLoggedIn => email != null;

  Future<void> loadUser() async {
    final data = await UserPrefs.getUserData();
    name = data['name'];
    email = data['email'];
    password = data['password'];
    notifyListeners();
  }

  Future<void> saveUser({
    required String name,
    required String email,
    required String password,
  }) async {
    this.name = name;
    this.email = email;
    this.password = password;

    await UserPrefs.saveUserData(name: name, email: email, password: password);

    notifyListeners();
  }

  Future<void> clearUser() async {
    name = null;
    email = null;
    password = null;
    await UserPrefs.clearUserData();
    notifyListeners();
  }
}
