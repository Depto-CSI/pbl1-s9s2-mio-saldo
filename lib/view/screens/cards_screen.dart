import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mio_app/bloc/cards/cards_bloc.dart';
import 'package:mio_app/bloc/cards/cards_event.dart';
import 'package:mio_app/bloc/cards/cards_state.dart';
import 'package:mio_app/view/components/card_tile.dart';
import 'package:mio_app/view/components/new_card_form.dart';

/// The cards of the account: select, add and remove.
class CardsScreen extends StatelessWidget {
  const CardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CardsBloc, CardsState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: Text('Mis tarjetas · activa ${state.activeNumber}'),
          ),
          body: Column(
            children: [
              Expanded(
                child: ListView(
                  children: [
                    for (final card in state.cards)
                      CardTile(
                        card: card,
                        isActive: card.number == state.activeNumber,
                        onSelect: () => context.read<CardsBloc>().add(
                          ActiveCardSelected(card.number),
                        ),
                        onRemove: () => context.read<CardsBloc>().add(
                          CardRemoved(card.number),
                        ),
                      ),
                  ],
                ),
              ),
              NewCardForm(
                onAdd: (card) => context.read<CardsBloc>().add(CardAdded(card)),
              ),
            ],
          ),
        );
      },
    );
  }
}
