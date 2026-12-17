/// Something that happened in the balance screen.
abstract class BalanceEvent {}

/// The screen asked for the balance of a card.
class BalanceRequested extends BalanceEvent {
  final String cardNumber;

  BalanceRequested(this.cardNumber);
}
