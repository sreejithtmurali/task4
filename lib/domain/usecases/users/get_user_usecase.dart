import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../core/error/failures.dart';
import '../../../core/usecases/usecase.dart';
import '../../entities/user.dart';
import '../../repositories/users_repository.dart';

class GetUserUseCase implements UseCase<User, GetUserParams> {
  final UsersRepository repository;

  GetUserUseCase(this.repository);

  @override
  Future<Either<Failure, User>> call(GetUserParams params) async {
    return await repository.getUser(params.id);
  }
}

class GetUserParams extends Equatable {
  final int id;

  const GetUserParams({required this.id});

  @override
  List<Object> get props => [id];
}