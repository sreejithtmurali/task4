import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../core/error/failures.dart';
import '../../../core/usecases/usecase.dart';
import '../../repositories/users_repository.dart';

class DeleteUserUseCase implements UseCase<void, DeleteUserParams> {
  final UsersRepository repository;

  DeleteUserUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(DeleteUserParams params) async {
    return await repository.deleteUser(params.id);
  }
}

class DeleteUserParams extends Equatable {
  final int id;

  const DeleteUserParams({required this.id});

  @override
  List<Object> get props => [id];
}