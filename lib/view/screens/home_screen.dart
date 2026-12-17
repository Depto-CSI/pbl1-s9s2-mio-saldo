import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mio_app/bloc/cards/cards_bloc.dart';
import 'package:mio_app/bloc/cards/cards_state.dart';

/// Home of the app, with the active card.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: BlocBuilder<CardsBloc, CardsState>(
          builder: (context, state) {
            final active = state.activeCard;
            return Text('Tarjeta ${active.number} · ${active.owner}');
          },
        ),
      ),
      body: Center(
        child: FilledButton(
          onPressed: () => Navigator.pushNamed(context, '/cards'),
          child: const Text('Mis tarjetas'),
        ),
      ),
    );
  }
}
