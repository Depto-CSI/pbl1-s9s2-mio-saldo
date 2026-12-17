import 'package:mio_app/models/trip.dart';

enum BalanceStatus { initial, loading, success, empty, failure }

/// Balance and last trips of a card, with the status of the query.
class BalanceState {
  final BalanceStatus status;
  final int balance;
  final List<Trip> trips;
  final String? errorMessage;

  const BalanceState({
    this.status = BalanceStatus.initial,
    this.balance = 0,
    this.trips = const [],
    this.errorMessage,
  });

  BalanceState copyWith({
    BalanceStatus? status,
    int? balance,
    List<Trip>? trips,
    String? errorMessage,
    bool clearError = false,
  }) {
    return BalanceState(
      status: status ?? this.status,
      balance: balance ?? this.balance,
      trips: trips ?? this.trips,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }
}
