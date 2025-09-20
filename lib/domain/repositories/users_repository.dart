import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../entities/user.dart';
import '../entities/users_response.dart';

abstract class UsersRepository {
  Future<Either<Failure, UsersResponse>> getUsers(int page);
  Future<Either<Failure, User>> getUser(int id);
  Future<Either<Failure, User>> createUser({
    required String name,
    required String job,
  });
  Future<Either<Failure, User>> updateUser({
    required int id,
    required String name,
    required String job,
  });
  Future<Either<Failure, void>> deleteUser(int id);
}