import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/network/network_info.dart';
import 'connectivity_event.dart';
import 'connectivity_state.dart';

class ConnectivityBloc extends Bloc<ConnectivityEvent, ConnectivityState> {
  final NetworkInfo networkInfo;
  StreamSubscription<bool>? _connectivitySubscription;

  ConnectivityBloc(this.networkInfo) : super(ConnectivityInitial()) {
    on<CheckConnectivityEvent>(_onCheckConnectivity);
    on<ConnectivityChanged>(_onConnectivityChanged);
  }

  void _onCheckConnectivity(
      CheckConnectivityEvent event,
      Emitter<ConnectivityState> emit,
      ) async {
    final isConnected = await networkInfo.isConnected;
    emit(isConnected ? ConnectivityOnline() : ConnectivityOffline());

    await _connectivitySubscription?.cancel();
    _connectivitySubscription = networkInfo.onConnectivityChanged.listen(
          (isConnected) => add(ConnectivityChanged(isConnected)),
    );
  }

  void _onConnectivityChanged(
      ConnectivityChanged event,
      Emitter<ConnectivityState> emit,
      ) {
    emit(event.isConnected ? ConnectivityOnline() : ConnectivityOffline());
  }

  @override
  Future<void> close() {
    _connectivitySubscription?.cancel();
    return super.close();
  }
}