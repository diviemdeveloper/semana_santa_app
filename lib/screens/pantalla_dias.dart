import 'package:flutter/material.dart';
import '../utils/colores_app.dart';
import '../widgets/boton_cofrade.dart';
import 'pantalla_hermandades_por_dia.dart';

class PantallaDias extends StatelessWidget {
  const PantallaDias({super.key});

  final List<String> dias = const [
    'Domingo de Ramos',
    'Lunes Santo',
    'Martes Santo',
    'Miércoles Santo',
    'Jueves Santo',
    'La Madrugá',
    'Viernes Santo',
    'Sábado Santo',
    'Domingo de Resurrección',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColoresApp.fondo,
      appBar: AppBar(
        title: const Text('Semana Santa'),
        backgroundColor: ColoresApp.moradoCofrade,
        foregroundColor: ColoresApp.textoClaro,
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: dias.length,
        itemBuilder: (context, index) {
          return BotonCofrade(
            texto: dias[index],
            icono: Icons.chevron_right,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => PantallaHermandadesPorDia(dia: dias[index]),
                ),
              );
            },
          );
        },
      ),
    );
  }
}