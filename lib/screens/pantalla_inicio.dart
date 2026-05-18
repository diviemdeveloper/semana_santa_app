import 'package:flutter/material.dart';
import '../utils/colores_app.dart';
import '../widgets/boton_cofrade.dart';
import 'pantalla_dias.dart';

class PantallaInicio extends StatelessWidget {
  const PantallaInicio({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColoresApp.fondo,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(flex: 2),
            // Logo o título principal
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: ColoresApp.moradoCofrade.withOpacity(0.1),
              ),
              child: const Icon(
                Icons.church,
                size: 80,
                color: ColoresApp.moradoCofrade,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Cofrade App',
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: ColoresApp.moradoCofrade,
                letterSpacing: 2,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Semana Santa de Sevilla',
              style: TextStyle(
                fontSize: 16,
                color: ColoresApp.grisCofrade,
              ),
            ),
            const Spacer(),
            // Botón principal
            BotonCofrade(
              texto: 'SEMANA SANTA',
              icono: Icons.calendar_today,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const PantallaDias()),
                );
              },
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}