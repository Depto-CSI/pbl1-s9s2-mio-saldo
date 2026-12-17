import 'package:flutter/material.dart';
import 'package:mio_app/models/money.dart';
import 'package:mio_app/models/trip.dart';

/// A row of the trip list.
class TripTile extends StatelessWidget {
  final Trip trip;

  const TripTile({super.key, required this.trip});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.directions_bus),
      title: Text(trip.station),
      subtitle: Text(trip.time),
      trailing: Text('-${formatPesos(trip.fare)}'),
    );
  }
}
