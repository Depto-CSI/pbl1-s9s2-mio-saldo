import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mio_app/bloc/balance/balance_event.dart';
import 'package:mio_app/bloc/balance/balance_state.dart';
import 'package:mio_app/models/trip.dart';

/// Loads the balance and the last trips of a card.
class BalanceBloc extends Bloc<BalanceEvent, BalanceState> {
  final bool simulateFailure;

  static const Map<String, int> _balances = {
    '1001': 5000,
    '2002': 97000,
    '3003': 0,
  };

  static const Map<String, List<Trip>> _trips = {
    '1001': [
      Trip(station: 'Universidades', time: 'Hoy, 7:12', fare: 3500),
      Trip(station: 'Chiminangos', time: 'Ayer, 18:40', fare: 3500),
    ],
    '2002': [
      Trip(station: 'Menga', time: 'Hoy, 6:55', fare: 3500),
      Trip(station: 'Universidades', time: 'Ayer, 17:20', fare: 3500),
      Trip(station: 'Menga', time: 'Ayer, 7:05', fare: 3500),
    ],
  };

  BalanceBloc({this.simulateFailure = false}) : super(const BalanceState()) {
    on<BalanceRequested>(_onBalanceRequested);
  }

  Future<void> _onBalanceRequested(
    BalanceRequested event,
    Emitter<BalanceState> emit,
  ) async {
    emit(state.copyWith(status: BalanceStatus.loading, clearError: true));
    await Future.delayed(const Duration(seconds: 1));
    if (simulateFailure) {
      emit(
        state.copyWith(
          status: BalanceStatus.failure,
          errorMessage: 'No se pudo consultar el saldo.',
        ),
      );
      return;
    }
    final balance = _balances[event.cardNumber] ?? 0;
    final trips = _trips[event.cardNumber] ?? const [];
    final status = trips.isEmpty ? BalanceStatus.empty : BalanceStatus.success;
    emit(state.copyWith(status: status, balance: balance, trips: trips));
  }
}
