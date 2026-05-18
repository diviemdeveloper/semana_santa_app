import 'package:flutter/material.dart';
import '../utils/colores_app.dart';
import '../widgets/tarjeta_hermandad.dart';
import '../data/hermandades_data.dart';
import 'pantalla_detalle_hermandad.dart';

class PantallaHermandadesPorDia extends StatelessWidget {
  final String dia;

  const PantallaHermandadesPorDia({
    super.key,
    required this.dia,
  });

  @override
  Widget build(BuildContext context) {
    // Filtrar las hermandades que pertenecen a este día
    final hermandadesDelDia = listaHermandades
        .where((hermandad) => hermandad.dia == dia)
        .toList();

    return Scaffold(
      backgroundColor: ColoresApp.fondo,
      appBar: AppBar(
        title: Text(dia),
        backgroundColor: ColoresApp.moradoCofrade,
        foregroundColor: ColoresApp.textoClaro,
        centerTitle: true,
      ),
      body: hermandadesDelDia.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: ColoresApp.grisCofrade,
            ),
            const SizedBox(height: 16),
            Text(
              'No hay hermandades disponibles\npara $dia',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: ColoresApp.grisCofrade,
              ),
            ),
          ],
        ),
      )
          : ListView.builder(
        itemCount: hermandadesDelDia.length,
        itemBuilder: (context, index) {
          final hermandad = hermandadesDelDia[index];
          return TarjetaHermandad(
            hermandad: hermandad,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => PantallaDetalleHermandad(
                    hermandad: hermandad,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}