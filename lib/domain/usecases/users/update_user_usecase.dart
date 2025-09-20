import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../core/error/failures.dart';
import '../../../core/usecases/usecase.dart';
import '../../entities/user.dart';
import '../../repositories/users_repository.dart';

class UpdateUserUseCase implements UseCase<User, UpdateUserParams> {
  final UsersRepository repository;

  UpdateUserUseCase(this.repository);

  @override
  Future<Either<Failure, User>> call(UpdateUserParams params) async {
    return await repository.updateUser(
      id: params.id,
      name: params.name,
      job: params.job,
    );
  }
}

class UpdateUserParams extends Equatable {
  final int id;
  final String name;
  final String job;

  const UpdateUserParams({
    required this.id,
    required this.name,
    required this.job,
  });

  @override
  List<Object> get props => [id, name, job];
}