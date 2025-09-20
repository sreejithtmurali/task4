import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../generated/l10n.dart';
import '../../domain/entities/user.dart';
import '../bloc/connectivity/connectivity_bloc.dart';
import '../bloc/connectivity/connectivity_state.dart';
import '../bloc/users/users_bloc.dart';
import '../bloc/users/users_event.dart';
import '../bloc/users/users_state.dart';
import 'no_network_page.dart';
import 'profile_page.dart';
import 'user_detail_page.dart';
import 'user_form_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();
  int _currentPage = 1;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    context.read<UsersBloc>().add(LoadUsersEvent(page: _currentPage));
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_isBottom) {
      final state = context.read<UsersBloc>().state;
      if (state is UsersLoaded && !state.hasReachedMax) {
        _currentPage++;
        context.read<UsersBloc>().add(LoadUsersEvent(page: _currentPage));
      }
    }
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll * 0.9);
  }

  Future<void> _onRefresh() async {
    _currentPage = 1;
    context.read<UsersBloc>().add(
      LoadUsersEvent(page: _currentPage, isRefresh: true),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(S.of(context).home_title),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const ProfilePage()),
              );
            },
          ),
        ],
      ),
      body: MultiBlocListener(
        listeners: [
          BlocListener<ConnectivityBloc, ConnectivityState>(
            listener: (context, state) {
              if (state is ConnectivityOffline) {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (_) => const NoNetworkPage()),
                );
              }
            },
          ),
        ],
        child: BlocBuilder<UsersBloc, UsersState>(
          builder: (context, state) {
            if (state is UsersLoading && _currentPage == 1) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is UsersLoaded) {
              return RefreshIndicator(
                onRefresh: _onRefresh,
                child: ListView.builder(
                  controller: _scrollController,
                  itemCount: state.hasReachedMax
                      ? state.allUsers.length
                      : state.allUsers.length + 1,
                  itemBuilder: (context, index) {
                    if (index >= state.allUsers.length) {
                      return const Padding(
                        padding: EdgeInsets.all(16.0),
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }
                    return _UserListItem(user: state.allUsers[index]);
                  },
                ),
              );
            } else if (state is UsersError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.error_outline,
                      size: 64,
                      color: Colors.grey.shade400,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      state.message,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey.shade600,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        _currentPage = 1;
                        context.read<UsersBloc>().add(
                          LoadUsersEvent(page: _currentPage, isRefresh: true),
                        );
                      },
                      child: Text(S.of(context).retry),
                    ),
                  ],
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
      floatingActionButton: BlocBuilder<ConnectivityBloc, ConnectivityState>(
        builder: (context, connectivityState) {
          final isOnline = connectivityState is ConnectivityOnline;
          return FloatingActionButton(
            onPressed: isOnline
                ? () async {
              final result = await Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const UserFormPage(isEdit: false),
                ),
              );
              if (result == true) {
                _onRefresh();
              }
            }
                : () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(S.of(context).action_disabled_offline),
                ),
              );
            },
            backgroundColor: isOnline ? null : Colors.grey,
            child: const Icon(Icons.add),
          );
        },
      ),
    );
  }
}

class _UserListItem extends StatelessWidget {
  final User user;

  const _UserListItem({Key? key, required this.user}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.grey.shade300,
          backgroundImage: CachedNetworkImageProvider(user.avatar),
          child: user.avatar.isEmpty
              ? Icon(Icons.person, color: Colors.grey.shade600)
              : null,
        ),
        title: Text(
          user.fullName,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(user.email),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => UserDetailPage(userId: user.id),
            ),
          );
        },
      ),
    );
  }
}