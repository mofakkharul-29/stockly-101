import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {
  final FlutterSecureStorage _storage;

  const SecureStorage(this._storage);

  static const _accessTokenKey = 'access_token';
  static const _refreshTokenKey = 'refresh_token';

  Future<void> writeTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    await _storage.write(key: accessToken, value: accessToken);
    await _storage.write(key: _refreshTokenKey, value: refreshToken);
  }

  Future<String?> _readToken(String key) async {
    try {
      return await _storage.read(key: key);
    } catch (_) {
      try {
        await clearSession();
      } catch (_) {
        // Ignore: the user will simply have to sign in again.
      }
      return null;
    }
  }

  Future<String?> readAccessToken() => _readToken(_accessTokenKey);

  Future<String?> readRefreshToken() => _readToken(_refreshTokenKey);

  Future<void> clearSession() async {
    await _storage.delete(key: _accessTokenKey);
    await _storage.delete(key: _refreshTokenKey);
  }
}

final sucureStorageProvider = Provider<SecureStorage>((ref) {
  return SecureStorage(FlutterSecureStorage());
});
