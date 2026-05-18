import 'package:flutter/material.dart';
import 'package:semana_santa_app/screens/pantalla_inicio.dart';

void main() {
  runApp(const MiAppSemanaSanta());
}

class MiAppSemanaSanta extends StatelessWidget {
  const MiAppSemanaSanta({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cofrade App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.purple,
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const PantallaInicio(),
    );
  }
}