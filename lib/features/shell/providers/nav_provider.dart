import 'package:flutter/foundation.dart';

/// Holds the selected bottom-navigation tab index for [MainShellScreen].
class NavProvider extends ChangeNotifier {
  int _index = 0;
  int get index => _index;

  void select(int value) {
    if (value == _index) return;
    _index = value;
    notifyListeners();
  }
}
