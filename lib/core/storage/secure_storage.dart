import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {

  SecureStorage._();

  static const FlutterSecureStorage _storage = FlutterSecureStorage();

  static const String tokenKey = "token";
  static const String studentIdKey = "studentId";

  // ===========================
  // Token
  // ===========================

  static Future<void> saveToken(String token) async {

    await _storage.write(
      key: tokenKey,
      value: token,
    );
  }

  static Future<String?> getToken() async {

    return await _storage.read(
      key: tokenKey,
    );
  }

  static Future<void> deleteToken() async {
    await _storage.delete(
      key: tokenKey,
    );
  }

  // ===========================
  // Student Id
  // ===========================

  static Future<void> saveStudentId(int studentId) async {
    await _storage.write(
      key: studentIdKey,
      value: studentId.toString(),
    );
  }

  static Future<int?> getStudentId() async {
    final value = await _storage.read(
      key: studentIdKey,
    );

    if (value == null) {
      return null;
    }

    return int.tryParse(value);
  }

  static Future<void> deleteStudentId() async {
    await _storage.delete(
      key: studentIdKey,
    );
  }

  // ===========================
  // Clear Storage
  // ===========================

  static Future<void> clear() async {
    await _storage.deleteAll();
  }
}