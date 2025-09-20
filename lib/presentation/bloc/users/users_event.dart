import 'package:equatable/equatable.dart';

abstract class UsersEvent extends Equatable {
  const UsersEvent();

  @override
  List<Object> get props => [];
}

class LoadUsersEvent extends UsersEvent {
  final int page;
  final bool isRefresh;

  const LoadUsersEvent({required this.page, this.isRefresh = false});

  @override
  List<Object> get props => [page, isRefresh];
}

class LoadUserDetailEvent extends UsersEvent {
  final int userId;

  const LoadUserDetailEvent(this.userId);

  @override
  List<Object> get props => [userId];
}

class CreateUserEvent extends UsersEvent {
  final String name;
  final String job;

  const CreateUserEvent({required this.name, required this.job});

  @override
  List<Object> get props => [name, job];
}

class UpdateUserEvent extends UsersEvent {
  final int id;
  final String name;
  final String job;

  const UpdateUserEvent({
    required this.id,
    required this.name,
    required this.job,
  });

  @override
  List<Object> get props => [id, name, job];
}

class DeleteUserEvent extends UsersEvent {
  final int userId;

  const DeleteUserEvent(this.userId);

  @override
  List<Object> get props => [userId];
}