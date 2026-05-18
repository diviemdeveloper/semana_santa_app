import 'package:flutter/material.dart';
import '../utils/colores_app.dart';
import '../models/hermandad.dart';

class PantallaHorario extends StatelessWidget {
  final Hermandad hermandad;

  const PantallaHorario({
    super.key,
    required this.hermandad,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColoresApp.fondo,
      appBar: AppBar(
        title: Text('Horario - ${hermandad.nombre}'),
        backgroundColor: ColoresApp.moradoCofrade,
        foregroundColor: ColoresApp.textoClaro,
        centerTitle: true,
      ),
      body: hermandad.horario.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.schedule,
              size: 64,
              color: ColoresApp.grisCofrade,
            ),
            const SizedBox(height: 16),
            Text(
              'Horario no disponible\ntodavía',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: ColoresApp.grisCofrade,
              ),
            ),
          ],
        ),
      )
          : SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              // Cabecera de la tabla
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: ColoresApp.moradoCofrade,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                ),
                child: const Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        'CALLE',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: ColoresApp.textoClaro,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        'HORA',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: ColoresApp.textoClaro,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),
              // Filas de la tabla
              ...hermandad.horario.asMap().entries.map((entry) {
                final index = entry.key;
                final paso = entry.value;
                return Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: index.isEven
                        ? ColoresApp.fondo
                        : Colors.white,
                    border: Border(
                      bottom: BorderSide(
                        color: ColoresApp.moradoSuave,
                      ),
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Text(paso.calle),
                      ),
                      Expanded(
                        flex: 1,
                        child: Text(
                          paso.hora,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }),
              // Última línea (recogida)
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: ColoresApp.moradoSuave,
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(16),
                    bottomRight: Radius.circular(16),
                  ),
                ),
                child: const Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        'RECOGIDA',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        'FIN',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}