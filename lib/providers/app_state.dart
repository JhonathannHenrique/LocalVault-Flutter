import 'package:flutter/material.dart';
import '../models/user_profile.dart';
import '../services/settings_service.dart';
import '../services/profile_service.dart';
import '../services/secure_storage_service.dart';
import '../services/migration_service.dart';

class AppState extends ChangeNotifier {
  final SettingsService _settingsService;
  final ProfileService _profileService;
  final SecureStorageService _secureStorageService;
  late final MigrationService _migrationService;

  UserProfile? _userProfile;
  String? _authToken;

  AppState(this._settingsService, this._profileService, this._secureStorageService) {
    _migrationService = MigrationService(
      settingsService: _settingsService,
      profileService: _profileService,
    );
    _loadData();
  }

  // Load initial data
  void _loadData() {
    _userProfile = _profileService.getUserProfile();
    _loadToken();
  }

  Future<void> _loadToken() async {
    _authToken = await _secureStorageService.getToken();
    notifyListeners();
  }

  // Settings getters/setters
  bool get isDarkMode => _settingsService.isDarkMode;
  String get language => _settingsService.language;
  bool get notificationsEnabled => _settingsService.notificationsEnabled;
  int get dataVersion => _settingsService.dataVersion;

  Future<void> toggleDarkMode(bool value) async {
    await _settingsService.setDarkMode(value);
    notifyListeners();
  }

  Future<void> setLanguage(String value) async {
    await _settingsService.setLanguage(value);
    notifyListeners();
  }

  Future<void> toggleNotifications(bool value) async {
    await _settingsService.setNotificationsEnabled(value);
    notifyListeners();
  }

  // Profile getters/setters
  UserProfile? get userProfile => _userProfile;

  Future<void> saveProfile(UserProfile profile) async {
    await _profileService.saveUserProfile(profile);
    _userProfile = profile;
    notifyListeners();
  }

  Future<void> deleteProfile() async {
    await _profileService.deleteUserProfile();
    _userProfile = null;
    notifyListeners();
  }

  // Secure storage getters/setters
  String? get authToken => _authToken;

  Future<void> saveToken(String token) async {
    await _secureStorageService.saveToken(token);
    _authToken = token;
    notifyListeners();
  }

  Future<void> deleteToken() async {
    await _secureStorageService.deleteToken();
    _authToken = null;
    notifyListeners();
  }

  // Migration
  Future<void> runMigration() async {
    await _migrationService.checkAndRunMigration();
    _loadData();
    notifyListeners();
  }
}
