import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsModel extends ChangeNotifier {
  SettingsModel(this.prefs);
  final SharedPreferencesAsync prefs;
  bool dark = false;
  Future<void> restore() async {
    dark = await prefs.getBool('dark') ?? false;
    notifyListeners();
  }

  Future<void> change(bool value) async {
    await prefs.setBool('dark', value);
    dark = value;
    notifyListeners();
  }
}
