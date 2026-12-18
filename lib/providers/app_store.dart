import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppStore extends ChangeNotifier {
  AppStore(this._prefs) {
    darkMode = _prefs.getBool('darkMode') ?? false;
    try {
      selected = (jsonDecode(_prefs.getString('selected') ?? '[]') as List)
          .whereType<int>()
          .toList();
    } catch (_) {
      selected = [];
    }
  }
  final SharedPreferences _prefs;
  late bool darkMode;
  late List<int> selected;

  bool contains(int id) => selected.contains(id);
  void toggle(int id) {
    if (contains(id)) {
      selected.remove(id);
    } else {
      selected.add(id);
    }
    notifyListeners();
    _prefs.setString('selected', jsonEncode(selected));
  }

  void setTheme(bool value) {
    darkMode = value;
    notifyListeners();
    _prefs.setBool('darkMode', value);
  }
}
