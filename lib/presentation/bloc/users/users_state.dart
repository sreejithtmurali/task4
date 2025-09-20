import 'package:equatable/equatable.dart';
import '../../../domain/entities/user.dart';
import '../../../domain/entities/users_response.dart';

abstract class UsersState extends Equatable {
  const UsersState();

  @override
  List<Object?> get props => [];
}

class UsersInitial extends UsersState {}

class UsersLoading extends UsersState {}

class UsersLoaded extends UsersState {
  final UsersResponse usersResponse;
  final List<User> allUsers;
  final bool hasReachedMax;

  const UsersLoaded({
    required this.usersResponse,
    required this.allUsers,
    required this.hasReachedMax,
  });

  @override
  List<Object> get props => [usersResponse, allUsers, hasReachedMax];

  UsersLoaded copyWith({
    UsersResponse? usersResponse,
    List<User>? allUsers,
    bool? hasReachedMax,
  }) {
    return UsersLoaded(
      usersResponse: usersResponse ?? this.usersResponse,
      allUsers: allUsers ?? this.allUsers,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
    );
  }
}

class UserDetailLoading extends UsersState {}

class UserDetailLoaded extends UsersState {
  final User user;

  const UserDetailLoaded(this.user);

  @override
  List<Object> get props => [user];
}

class UsersError extends UsersState {
  final String message;

  const UsersError(this.message);

  @override
  List<Object> get props => [message];
}

class UserCreated extends UsersState {
  final User user;

  const UserCreated(this.user);

  @override
  List<Object> get props => [user];
}

class UserUpdated extends UsersState {
  final User user;

  const UserUpdated(this.user);

  @override
  List<Object> get props => [user];
}

class UserDeleted extends UsersState {}