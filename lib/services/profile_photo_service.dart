import 'dart:io';
import 'package:shared_preferences/shared_preferences.dart';

class ProfilePhotoService {
  static String _getPhotoKey(String username) {
    return 'profile_photo_$username';
  }

  // Get profile photo path for a user
  static Future<String?> getProfilePhotoPath(String username) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_getPhotoKey(username));
  }

  // Check if profile photo exists
  static Future<bool> hasProfilePhoto(String username) async {
    final path = await getProfilePhotoPath(username);
    if (path == null) return false;
    return File(path).existsSync();
  }
}

