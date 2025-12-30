import 'package:flutter/material.dart';
import 'Screens/mapremierepage.dart';

void main() {
  runApp(const MonApplication());
}
//Point d'entrée de l'application Flutter

class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  // ce widget est le debut de la racine de l'application
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Streaming App',
      debugShowCheckedModeBanner: false,
      home: const MapremierePage(),
    );
  }
}



