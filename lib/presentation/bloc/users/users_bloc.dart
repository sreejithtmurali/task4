import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entities/user.dart';
import '../../../domain/usecases/users/create_user_usecase.dart';
import '../../../domain/usecases/users/delete_user_usecase.dart';
import '../../../domain/usecases/users/get_user_usecase.dart';
import '../../../domain/usecases/users/get_users_usecase.dart';
import '../../../domain/usecases/users/update_user_usecase.dart';
import 'users_event.dart';
import 'users_state.dart';

class UsersBloc extends Bloc<UsersEvent, UsersState> {
  final GetUsersUseCase getUsersUseCase;
  final GetUserUseCase getUserUseCase;
  final CreateUserUseCase createUserUseCase;
  final UpdateUserUseCase updateUserUseCase;
  final DeleteUserUseCase deleteUserUseCase;

  List<User> _allUsers = [];

  UsersBloc({
    required this.getUsersUseCase,
    required this.getUserUseCase,
    required this.createUserUseCase,
    required this.updateUserUseCase,
    required this.deleteUserUseCase,
  }) : super(UsersInitial()) {
    on<LoadUsersEvent>(_onLoadUsers);
    on<LoadUserDetailEvent>(_onLoadUserDetail);
    on<CreateUserEvent>(_onCreateUser);
    on<UpdateUserEvent>(_onUpdateUser);
    on<DeleteUserEvent>(_onDeleteUser);
  }

  void _onLoadUsers(
      LoadUsersEvent event,
      Emitter<UsersState> emit,
      ) async {
    if (event.isRefresh) {
      _allUsers.clear();
      emit(UsersLoading());
    } else if (state is UsersInitial) {
      emit(UsersLoading());
    }

    final result = await getUsersUseCase(GetUsersParams(page: event.page));

    result.fold(
          (failure) => emit(UsersError(failure.message)),
          (usersResponse) {
        if (event.isRefresh) {
          _allUsers = usersResponse.data;
        } else {
          _allUsers.addAll(usersResponse.data);
        }

        final hasReachedMax = event.page >= usersResponse.totalPages;

        emit(UsersLoaded(
          usersResponse: usersResponse,
          allUsers: List.from(_allUsers),
          hasReachedMax: hasReachedMax,
        ));
      },
    );
  }

  void _onLoadUserDetail(
      LoadUserDetailEvent event,
      Emitter<UsersState> emit,
      ) async {
    emit(UserDetailLoading());
    final result = await getUserUseCase(GetUserParams(id: event.userId));
    result.fold(
          (failure) => emit(UsersError(failure.message)),
          (user) => emit(UserDetailLoaded(user)),
    );
  }

  void _onCreateUser(
      CreateUserEvent event,
      Emitter<UsersState> emit,
      ) async {
    final result = await createUserUseCase(CreateUserParams(
      name: event.name,
      job: event.job,
    ));
    result.fold(
          (failure) => emit(UsersError(failure.message)),
          (user) => emit(UserCreated(user)),
    );
  }

  void _onUpdateUser(
      UpdateUserEvent event,
      Emitter<UsersState> emit,
      ) async {
    final result = await updateUserUseCase(UpdateUserParams(
      id: event.id,
      name: event.name,
      job: event.job,
    ));
    result.fold(
          (failure) => emit(UsersError(failure.message)),
          (user) => emit(UserUpdated(user)),
    );
  }

  void _onDeleteUser(
      DeleteUserEvent event,
      Emitter<UsersState> emit,
      ) async {
    final result = await deleteUserUseCase(DeleteUserParams(id: event.userId));
    result.fold(
          (failure) => emit(UsersError(failure.message)),
          (_) => emit(UserDeleted()),
    );
  }
}