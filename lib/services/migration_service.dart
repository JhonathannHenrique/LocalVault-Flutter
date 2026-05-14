import 'settings_service.dart';
import 'profile_service.dart';
import '../models/user_profile.dart';

class MigrationService {
  final SettingsService settingsService;
  final ProfileService profileService;

  MigrationService({
    required this.settingsService,
    required this.profileService,
  });

  Future<void> checkAndRunMigration() async {
    int currentVersion = settingsService.dataVersion;

    if (currentVersion < 2) {
      await _migrateToVersion2();
    }
  }

  Future<void> _migrateToVersion2() async {
    print('Starting migration to version 2...');

    // Simulate migration logic
    // For example, if we had old keys in SharedPreferences, we could move them to Hive
    UserProfile? currentProfile = profileService.getUserProfile();
    
    if (currentProfile != null) {
      // Perform some transformation
      UserProfile migratedProfile = currentProfile.copyWith(
        score: currentProfile.score + 100, // Reward for migration!
      );
      await profileService.saveUserProfile(migratedProfile);
    }

    // Update version in SharedPreferences
    await settingsService.setDataVersion(2);
    print('Migration to version 2 completed.');
  }
}
