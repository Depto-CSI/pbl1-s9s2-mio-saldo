import 'package:mio_app/models/transit_card.dart';

/// The cards of the account and the active one.
class CardsState {
  final List<TransitCard> cards;
  final String activeNumber;

  const CardsState({required this.cards, required this.activeNumber});

  TransitCard get activeCard =>
      cards.firstWhere((card) => card.number == activeNumber);

  CardsState copyWith({List<TransitCard>? cards, String? activeNumber}) {
    return CardsState(
      cards: cards ?? this.cards,
      activeNumber: activeNumber ?? this.activeNumber,
    );
  }
}
