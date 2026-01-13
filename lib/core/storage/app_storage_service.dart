import 'package:shared_preferences/shared_preferences.dart';

/// Service for managing app storage using SharedPreferences.
class AppStorageService {
  AppStorageService._();

  static const String _keyOnboardingCompleted = 'onboarding_completed';

  /// Checks if onboarding has been completed.
  static Future<bool> isOnboardingCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyOnboardingCompleted) ?? false;
  }

  /// Marks onboarding as completed.
  static Future<void> setOnboardingCompleted(bool completed) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyOnboardingCompleted, completed);
  }
}
