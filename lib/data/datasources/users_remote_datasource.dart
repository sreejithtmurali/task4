import 'package:dio/dio.dart';
import '../../core/error/exceptions.dart';
import '../../core/network/dio_client.dart';
import '../models/user_model.dart';
import '../models/users_response_model.dart';

abstract class UsersRemoteDataSource {
  Future<UsersResponseModel> getUsers(int page);
  Future<UserModel> getUser(int id);
  Future<UserModel> createUser({
    required String name,
    required String job,
  });
  Future<UserModel> updateUser({
    required int id,
    required String name,
    required String job,
  });
  Future<void> deleteUser(int id);
}

class UsersRemoteDataSourceImpl implements UsersRemoteDataSource {
  final DioClient client;

  UsersRemoteDataSourceImpl(this.client);

  @override
  Future<UsersResponseModel> getUsers(int page) async {
    try {
      final response = await client.get(
        '/users',
        queryParameters: {'page': page},
      );
      return UsersResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      throw ServerException(_handleDioError(e));
    }
  }

  @override
  Future<UserModel> getUser(int id) async {
    try {
      final response = await client.get('/users/$id');
      return UserModel.fromJson(response.data['data']);
    } on DioException catch (e) {
      throw ServerException(_handleDioError(e));
    }
  }

  @override
  Future<UserModel> createUser({
    required String name,
    required String job,
  }) async {
    try {
      final response = await client.post(
        '/users',
        data: {'name': name, 'job': job},
      );
      // ReqRes returns different structure for create
      final userData = response.data;
      return UserModel(
        id: int.tryParse(userData['id'].toString()) ?? DateTime.now().millisecondsSinceEpoch,
        email: '$name@example.com', // Mock email
        firstName: name.split(' ').first,
        lastName: name.split(' ').length > 1 ? name.split(' ').last : '',
        avatar: 'https://reqres.in/img/faces/placeholder.jpg',
      );
    } on DioException catch (e) {
      throw ServerException(_handleDioError(e));
    }
  }

  @override
  Future<UserModel> updateUser({
    required int id,
    required String name,
    required String job,
  }) async {
    try {
      final response = await client.put(
        '/users/$id',
        data: {'name': name, 'job': job},
      );
      // ReqRes returns different structure for update
      final userData = response.data;
      return UserModel(
        id: id,
        email: '$name@example.com', // Mock email
        firstName: name.split(' ').first,
        lastName: name.split(' ').length > 1 ? name.split(' ').last : '',
        avatar: 'https://reqres.in/img/faces/placeholder.jpg',
      );
    } on DioException catch (e) {
      throw ServerException(_handleDioError(e));
    }
  }

  @override
  Future<void> deleteUser(int id) async {
    try {
      await client.delete('/users/$id');
    } on DioException catch (e) {
      throw ServerException(_handleDioError(e));
    }
  }

  String _handleDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return 'Connection timeout';
      case DioExceptionType.badResponse:
        return 'Server error: ${e.response?.statusCode}';
      case DioExceptionType.cancel:
        return 'Request cancelled';
      default:
        return 'Network error occurred';
    }
  }
}