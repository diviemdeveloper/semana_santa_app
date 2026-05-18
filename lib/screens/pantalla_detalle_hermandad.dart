import 'package:flutter/material.dart';
import '../utils/colores_app.dart';
import '../models/hermandad.dart';
import 'pantalla_horario.dart';

class PantallaDetalleHermandad extends StatelessWidget {
  final Hermandad hermandad;

  const PantallaDetalleHermandad({
    super.key,
    required this.hermandad,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColoresApp.fondo,
      appBar: AppBar(
        title: Text(hermandad.nombre),
        backgroundColor: ColoresApp.moradoCofrade,
        foregroundColor: ColoresApp.textoClaro,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Foto del titular (espacio para que añadas la imagen)
            Center(
              child: Container(
                width: double.infinity,
                height: 250,
                decoration: BoxDecoration(
                  color: ColoresApp.moradoSuave,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: hermandad.fotoTitular.isNotEmpty
                    ? ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset(
                    'assets/titulares/${hermandad.fotoTitular}',
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.image_not_supported,
                            size: 50,
                            color: ColoresApp.grisCofrade,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Foto del titular\n${hermandad.nombre}',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: ColoresApp.grisCofrade),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
                    : Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.image,
                        size: 50,
                        color: ColoresApp.grisCofrade,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Aquí irá la foto del titular\n${hermandad.nombre}',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: ColoresApp.grisCofrade),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Tarjeta con información
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'INFORMACIÓN',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: ColoresApp.moradoCofrade,
                      ),
                    ),
                    const Divider(color: ColoresApp.moradoClaro),
                    const SizedBox(height: 8),
                    _filaInfo(Icons.people, 'Nazarenos', '${hermandad.nazarenos}'),
                    const SizedBox(height: 12),
                    _filaInfo(Icons.group, 'Hermanos', '${hermandad.hermanos}'),
                    const SizedBox(height: 12),
                    _filaInfo(Icons.date_range, 'Año de fundación', '${hermandad.anoFundacion}'),
                    const SizedBox(height: 12),
                    _filaInfo(Icons.timer, 'Tiempo por carrera oficial', hermandad.tiempoPaso),
                    const SizedBox(height: 12),
                    _filaInfo(Icons.location_on, 'Iglesia', hermandad.iglesia),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Botón de horario
            Center(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PantallaHorario(hermandad: hermandad),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColoresApp.moradoCofrade,
                  foregroundColor: ColoresApp.textoClaro,
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.schedule),
                    SizedBox(width: 12),
                    Text(
                      'HORARIO',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _filaInfo(IconData icono, String label, String valor) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icono, size: 22, color: ColoresApp.moradoClaro),
        const SizedBox(width: 12),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: const TextStyle(fontSize: 15, color: ColoresApp.textoOscuro),
              children: [
                TextSpan(
                  text: '$label: ',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                TextSpan(text: valor),
              ],
            ),
          ),
        ),
      ],
    );
  }
}