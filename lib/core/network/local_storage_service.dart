import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  final FlutterSecureStorage _secureStorage;
  final SharedPreferences _prefs;

  LocalStorageService({
    required FlutterSecureStorage secureStorage,
    required SharedPreferences prefs,
  })  : _secureStorage = secureStorage,
        _prefs = prefs;

  // Secure storage for sensitive data
  Future<void> saveToken(String token) async {
    await _secureStorage.write(key: 'auth_token', value: token);
  }

  Future<String?> getToken() async {
    return await _secureStorage.read(key: 'auth_token');
  }

  Future<void> deleteToken() async {
    await _secureStorage.delete(key: 'auth_token');
  }

  // SharedPreferences for non-sensitive data
  Future<void> saveUserId(int userId) async {
    await _prefs.setInt('user_id', userId);
  }

  int? getUserId() => _prefs.getInt('user_id');

  Future<void> saveUserName(String name) async {
    await _prefs.setString('user_name', name);
  }

  String? getUserName() => _prefs.getString('user_name');

  Future<void> saveUserEmail(String email) async {
    await _prefs.setString('user_email', email);
  }

  String? getUserEmail() => _prefs.getString('user_email');

  Future<void> saveUserPhoto(String photo) async {
    await _prefs.setString('user_photo', photo);
  }

  String? getUserPhoto() => _prefs.getString('user_photo');

  Future<void> saveIsLoggedIn(bool value) async {
    await _prefs.setBool('is_logged_in', value);
  }

  bool getIsLoggedIn() => _prefs.getBool('is_logged_in') ?? false;

  Future<void> clearAll() async {
    await _secureStorage.deleteAll();
    await _prefs.clear();
  }
}
