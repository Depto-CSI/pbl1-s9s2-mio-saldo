import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mio_app/bloc/balance/balance_bloc.dart';
import 'package:mio_app/bloc/cards/cards_bloc.dart';
import 'package:mio_app/theme/app_theme.dart';
import 'package:mio_app/view/screens/balance_screen.dart';
import 'package:mio_app/view/screens/cards_screen.dart';
import 'package:mio_app/view/screens/home_screen.dart';

void main() {
  runApp(BlocProvider(create: (context) => CardsBloc(), child: const App()));
}

/// Root of the app, with the route table.
class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MIO',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/cards': (context) => const CardsScreen(),
        '/balance': (context) => BlocProvider(
          create: (context) => BalanceBloc(),
          child: const BalanceScreen(),
        ),
      },
    );
  }
}
