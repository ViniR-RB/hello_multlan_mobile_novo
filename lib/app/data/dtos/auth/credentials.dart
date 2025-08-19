import 'package:flutter/cupertino.dart';

class Credentials extends ChangeNotifier {
  String email;
  String password;

  setEmail(String email) {
    this.email = email;
    notifyListeners();
  }

  setPassword(String password) {
    this.password = password;
    notifyListeners();
  }

  Credentials({required this.email, required this.password});
}
