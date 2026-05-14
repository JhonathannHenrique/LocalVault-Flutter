import 'package:hive_flutter/hive_flutter.dart';
import '../models/user_profile.dart';

class ProfileService {
  static const String _boxName = 'user_profile_box';

  Future<void> init() async {
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(UserProfileAdapter());
    }
    await Hive.openBox<UserProfile>(_boxName);
  }

  Box<UserProfile> get _box => Hive.box<UserProfile>(_boxName);

  UserProfile? getUserProfile() {
    return _box.get('current_user');
  }

  Future<void> saveUserProfile(UserProfile profile) async {
    await _box.put('current_user', profile);
  }

  Future<void> deleteUserProfile() async {
    await _box.delete('current_user');
  }

  Future<void> clearAll() async {
    await _box.clear();
  }
}
