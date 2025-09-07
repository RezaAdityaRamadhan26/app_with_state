import 'package:flutter/foundation.dart';

class CounterModel extends ChangeNotifier {
  int value = 0;
  final List<int> history = [];

  void inc() {
    value++;
    history.add(value);
    notifyListeners();
  }

  void dec() {
    if (value > 0) {
      value--;
      history.add(value);
      notifyListeners();
    }
  }

  void reset() {
    value = 0;
    history.clear();
    notifyListeners();
  }

  void clearHistory() {
    history.clear();
    notifyListeners();
  }
}
