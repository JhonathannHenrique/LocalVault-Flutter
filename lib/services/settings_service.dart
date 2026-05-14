import 'package:shared_preferences/shared_preferences.dart';

class SettingsService {
  static const String _keyDarkMode = 'dark_mode';
  static const String _keyLanguage = 'language';
  static const String _keyNotifications = 'notifications';
  static const String _keyDataVersion = 'data_version';

  final SharedPreferences _prefs;

  SettingsService(this._prefs);

  bool get isDarkMode => _prefs.getBool(_keyDarkMode) ?? false;
  String get language => _prefs.getString(_keyLanguage) ?? 'pt';
  bool get notificationsEnabled => _prefs.getBool(_keyNotifications) ?? true;
  int get dataVersion => _prefs.getInt(_keyDataVersion) ?? 1;

  Future<void> setDarkMode(bool value) async {
    await _prefs.setBool(_keyDarkMode, value);
  }

  Future<void> setLanguage(String value) async {
    await _prefs.setString(_keyLanguage, value);
  }

  Future<void> setNotificationsEnabled(bool value) async {
    await _prefs.setBool(_keyNotifications, value);
  }

  Future<void> setDataVersion(int value) async {
    await _prefs.setInt(_keyDataVersion, value);
  }

  Future<void> clearSettings() async {
    await _prefs.remove(_keyDarkMode);
    await _prefs.remove(_keyLanguage);
    await _prefs.remove(_keyNotifications);
  }
}
