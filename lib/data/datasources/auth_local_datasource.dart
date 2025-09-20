import 'package:sqflite/sqflite.dart';
import '../../core/error/exceptions.dart';
import '../models/auth_user_model.dart';

abstract class AuthLocalDataSource {
  Future<void> cacheUser(AuthUserModel user);
  Future<AuthUserModel?> getCachedUser();
  Future<void> clearUser();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final Database database;

  AuthLocalDataSourceImpl(this.database);

  @override
  Future<void> cacheUser(AuthUserModel user) async {
    try {
      await database.insert(
        'users',
        user.toJson(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    } catch (e) {
      throw CacheException('Failed to cache user: ${e.toString()}');
    }
  }

  @override
  Future<AuthUserModel?> getCachedUser() async {
    try {
      final result = await database.query('users', limit: 1);
      if (result.isEmpty) return null;
      return AuthUserModel.fromJson(result.first);
    } catch (e) {
      throw CacheException('Failed to get cached user: ${e.toString()}');
    }
  }

  @override
  Future<void> clearUser() async {
    try {
      await database.delete('users');
    } catch (e) {
      throw CacheException('Failed to clear user: ${e.toString()}');
    }
  }
}