import 'package:flutter/foundation.dart';

class UserProfileProvider extends ChangeNotifier {
  String _username = 'Guest';

  String get username => _username;

  void setUsername(String newName) {
    _username = newName;
    notifyListeners();
  }
}
