/// Nombre provisional de la mascota oficial de SPARK MATH.
abstract final class MascotInfo {
  static const name = 'Dayrxn';
}

/// Estados visuales reutilizables de la mascota.
/// Añadir un estado nuevo = añadir un valor aquí y su definición en tool/mascot_gen.py.
enum MascotMood {
  idle('en reposo'),
  curiosity('con curiosidad'),
  thinking('pensando'),
  happy('contento'),
  celebration('celebrando'),
  encouragement('animándote'),
  hint('ofreciendo una pista'),
  confused('con confusión leve'),
  focus('concentrado'),
  sleep('descansando'),
  surprise('sorprendido'),
  achievement('celebrando un logro');

  const MascotMood(this.label);

  /// Descripción en español para lectores de pantalla.
  final String label;
}
