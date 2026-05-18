import 'horario.dart';

class Hermandad {
  final String nombre;
  final String dia;
  final int nazarenos;
  final int hermanos;
  final int anoFundacion;
  final String tiempoPaso;      // Duración en carrera oficial
  final String iglesia;
  final String fotoTitular;     // Nombre del archivo (ej: "macarena_titular.jpg")
  final String fotoEscudo;      // Nombre del archivo (ej: "macarena_escudo.jpg")
  final List<Horario> horario;

  Hermandad({
    required this.nombre,
    required this.dia,
    required this.nazarenos,
    required this.hermanos,
    required this.anoFundacion,
    required this.tiempoPaso,
    required this.iglesia,
    required this.fotoTitular,
    required this.fotoEscudo,
    required this.horario,
  });
}