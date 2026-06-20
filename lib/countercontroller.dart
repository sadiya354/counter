import 'package:counter/model.dart';
import 'package:flutter/material.dart';

class countercontroller extends ChangeNotifier {
  countermodel _c = countermodel(0);
  countermodel get c => _c;
  void increment() {
    _c.count++;
    notifyListeners();
  }

  void decrement() {
      _c.count--;
      notifyListeners();
  }

  void reset() {
    _c.count = 0;
    notifyListeners();
  }
}
