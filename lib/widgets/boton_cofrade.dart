import 'package:flutter/material.dart';
import '../utils/colores_app.dart';

class BotonCofrade extends StatelessWidget {
  final String texto;
  final VoidCallback onPressed;
  final IconData? icono;

  const BotonCofrade({
    super.key,
    required this.texto,
    required this.onPressed,
    this.icono,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: ColoresApp.moradoCofrade,
          foregroundColor: ColoresApp.textoClaro,
          minimumSize: const Size(double.infinity, 60),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          elevation: 5,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icono != null) ...[
              Icon(icono, color: ColoresApp.dorado),
              const SizedBox(width: 12),
            ],
            Text(
              texto,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}