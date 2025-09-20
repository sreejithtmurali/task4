import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../core/error/failures.dart';
import '../../../core/usecases/usecase.dart';
import '../../entities/users_response.dart';
import '../../repositories/users_repository.dart';

class GetUsersUseCase implements UseCase<UsersResponse, GetUsersParams> {
  final UsersRepository repository;

  GetUsersUseCase(this.repository);

  @override
  Future<Either<Failure, UsersResponse>> call(GetUsersParams params) async {
    return await repository.getUsers(params.page);
  }
}

class GetUsersParams extends Equatable {
  final int page;

  const GetUsersParams({required this.page});

  @override
  List<Object> get props => [page];
}