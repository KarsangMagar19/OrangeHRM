import 'package:firstflutter/auth/user_model.dart';
import 'package:flutter/material.dart';

class UserProvider extends ChangeNotifier {
  User _user = User(
      id: "",
      firstName: "",
      lastName: "",
      email: "",
      password: "",
      address: "",
      contact: "",
      notes: [],
      v: 0,
      token: "");
  User get user => _user;
  void setUser(String user) {
    _user = userFromJson(user);
    notifyListeners();
  }

  void setUserFromModel(User user) {
    _user = user;
    notifyListeners();
  }
}
