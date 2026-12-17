import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mio_app/bloc/balance/balance_bloc.dart';
import 'package:mio_app/bloc/balance/balance_event.dart';
import 'package:mio_app/bloc/balance/balance_state.dart';
import 'package:mio_app/bloc/cards/cards_bloc.dart';
import 'package:mio_app/models/money.dart';
import 'package:mio_app/view/components/balance_skeleton.dart';
import 'package:mio_app/view/components/trip_tile.dart';

/// Balance and last trips of the active card.
class BalanceScreen extends StatefulWidget {
  const BalanceScreen({super.key});

  @override
  State<BalanceScreen> createState() => _BalanceScreenState();
}

class _BalanceScreenState extends State<BalanceScreen> {
  @override
  void initState() {
    super.initState();
    _request();
  }

  void _request() {
    final number = context.read<CardsBloc>().state.activeNumber;
    context.read<BalanceBloc>().add(BalanceRequested(number));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Saldo'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => _request(),
          ),
        ],
      ),
      body: BlocBuilder<BalanceBloc, BalanceState>(
        builder: (context, state) {
          if (state.status == BalanceStatus.initial ||
              (state.status == BalanceStatus.loading && state.trips.isEmpty)) {
            return const BalanceSkeleton();
          }
          if (state.status == BalanceStatus.failure) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(state.errorMessage ?? 'Algo salió mal.'),
                  const SizedBox(height: 12),
                  FilledButton(
                    onPressed: () => _request(),
                    child: const Text('Reintentar'),
                  ),
                ],
              ),
            );
          }
          return Column(
            children: [
              if (state.status == BalanceStatus.loading)
                const LinearProgressIndicator(),
              ListTile(
                title: const Text('Saldo disponible'),
                subtitle: Text(
                  formatPesos(state.balance),
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
              ),
              if (state.status == BalanceStatus.empty)
                const Padding(
                  padding: EdgeInsets.all(24),
                  child: Text('Esta tarjeta todavía no tiene viajes.'),
                ),
              Expanded(
                child: ListView(
                  children: [
                    for (final trip in state.trips) TripTile(trip: trip),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
