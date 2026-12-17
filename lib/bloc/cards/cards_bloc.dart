import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mio_app/bloc/cards/cards_event.dart';
import 'package:mio_app/bloc/cards/cards_state.dart';
import 'package:mio_app/models/transit_card.dart';

/// Keeps the cards of the account and the active card.
class CardsBloc extends Bloc<CardsEvent, CardsState> {
  CardsBloc()
    : super(
        const CardsState(
          cards: [
            TransitCard(number: '1001', owner: 'Ana'),
            TransitCard(number: '2002', owner: 'Luis'),
            TransitCard(number: '3003', owner: 'Sofía'),
          ],
          activeNumber: '1001',
        ),
      ) {
    on<CardAdded>(_onCardAdded);
    on<CardRemoved>(_onCardRemoved);
    on<ActiveCardSelected>(_onActiveCardSelected);
  }

  void _onCardAdded(CardAdded event, Emitter<CardsState> emit) {
    emit(state.copyWith(cards: [...state.cards, event.card]));
  }

  void _onCardRemoved(CardRemoved event, Emitter<CardsState> emit) {
    if (event.number == state.activeNumber) {
      return;
    }
    final cards = state.cards
        .where((card) => card.number != event.number)
        .toList();
    emit(state.copyWith(cards: cards));
  }

  void _onActiveCardSelected(
    ActiveCardSelected event,
    Emitter<CardsState> emit,
  ) {
    emit(state.copyWith(activeNumber: event.number));
  }
}
