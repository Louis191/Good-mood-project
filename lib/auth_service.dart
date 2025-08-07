// lib/auth_service.dart
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const String _rememberedEmailKey = 'remembered_email';
  static const String _rememberedPasswordKey = 'remembered_password';
  static const String _userEmailKey = 'user_email';
  static const String _userPasswordKey = 'user_password';
  static const String _fullNameKey = 'fullName';

  Future<bool> signUpWithEmailAndPassword(String email, String password, String fullName) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_userEmailKey, email);
      await prefs.setString(_userPasswordKey, password);
      await prefs.setString(_fullNameKey, fullName);
      print('Simulated Signup Success for: $email');
      return true;
    } catch (e) {
      print('Simulated Signup Error: $e');
      return false;
    }
  }

  Future<bool> signInWithEmailAndPassword(String email, String password) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final storedEmail = prefs.getString(_userEmailKey);
      final storedPassword = prefs.getString(_userPasswordKey);
      final storedFullName = prefs.getString(_fullNameKey);

      if (email == storedEmail && password == storedPassword) {
        await prefs.setString(_rememberedEmailKey, email);
        await prefs.setString(_rememberedPasswordKey, password);
        if (storedFullName != null) {
          await prefs.setString(_fullNameKey, storedFullName);
        }
        print('Simulated Signin Success for: $email');
        return true;
      } else {
        print('Simulated Signin Error: Invalid credentials.');
        return false;
      }
    } catch (e) {
      print('Simulated Signin Error: $e');
      return false;
    }
  }

  Future<void> signOut() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_rememberedEmailKey);
      await prefs.remove(_rememberedPasswordKey);
      print('Simulated user signed out. Remembered credentials cleared.');
    } catch (e) {
      print('Simulated Sign out Error: $e');
      rethrow;
    }
  }

  Future<Map<String, String>> getRememberedCredentials() async {
    final prefs = await SharedPreferences.getInstance();
    String email = prefs.getString(_rememberedEmailKey) ?? '';
    String password = prefs.getString(_rememberedPasswordKey) ?? '';
    return {'email': email, 'password': password};
  }

  Future<String> getLocalFullName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_fullNameKey) ?? 'Guest User';
  }
}