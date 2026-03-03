import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/local_storage_service.dart';

abstract class AuthLocalDataSource {
  Future<void> cacheToken(String token);
  Future<String?> getCachedToken();
  Future<void> cacheUserData({
    required int userId,
    required String name,
    required String email,
    String? photo,
  });
  Future<bool> getIsLoggedIn();
  Future<void> clearCache();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final LocalStorageService storageService;

  AuthLocalDataSourceImpl({required this.storageService});

  @override
  Future<void> cacheToken(String token) async {
    try {
      await storageService.saveToken(token);
      await storageService.saveIsLoggedIn(true);
    } catch (e) {
      throw CacheException(message: 'Failed to cache token');
    }
  }

  @override
  Future<String?> getCachedToken() async {
    try {
      return await storageService.getToken();
    } catch (e) {
      throw CacheException(message: 'Failed to get cached token');
    }
  }

  @override
  Future<void> cacheUserData({
    required int userId,
    required String name,
    required String email,
    String? photo,
  }) async {
    try {
      await storageService.saveUserId(userId);
      await storageService.saveUserName(name);
      await storageService.saveUserEmail(email);
      if (photo != null) await storageService.saveUserPhoto(photo);
    } catch (e) {
      throw CacheException(message: 'Failed to cache user data');
    }
  }

  @override
  Future<bool> getIsLoggedIn() async {
    try {
      final token = await storageService.getToken();
      return token != null && storageService.getIsLoggedIn();
    } catch (e) {
      return false;
    }
  }

  @override
  Future<void> clearCache() async {
    try {
      await storageService.clearAll();
    } catch (e) {
      throw CacheException(message: 'Failed to clear cache');
    }
  }
}
