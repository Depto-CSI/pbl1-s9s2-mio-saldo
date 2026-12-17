import 'package:mio_app/models/transit_card.dart';

/// Something that happened in the cards screens.
abstract class CardsEvent {}

/// The passenger registered a new card.
class CardAdded extends CardsEvent {
  final TransitCard card;

  CardAdded(this.card);
}

/// The passenger removed a card.
class CardRemoved extends CardsEvent {
  final String number;

  CardRemoved(this.number);
}

/// The passenger chose the card to use.
class ActiveCardSelected extends CardsEvent {
  final String number;

  ActiveCardSelected(this.number);
}
