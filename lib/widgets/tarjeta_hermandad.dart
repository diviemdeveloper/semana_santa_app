import 'package:flutter/material.dart';
import '../models/hermandad.dart';
import '../utils/colores_app.dart';

class TarjetaHermandad extends StatelessWidget {
  final Hermandad hermandad;
  final VoidCallback onTap;

  const TarjetaHermandad({
    super.key,
    required this.hermandad,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: ColoresApp.moradoClaro.withOpacity(0.2),
            borderRadius: BorderRadius.circular(8),
          ),
          child: hermandad.fotoEscudo.isNotEmpty
              ? Image.asset(
            'assets/escudos/${hermandad.fotoEscudo}',
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) =>
            const Icon(Icons.church, size: 30),
          )
              : const Icon(Icons.church, size: 30),
        ),
        title: Text(
          hermandad.nombre,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        subtitle: Text('${hermandad.dia}'),
        trailing: const Icon(Icons.chevron_right, color: ColoresApp.moradoCofrade),
        onTap: onTap,
      ),
    );
  }
}