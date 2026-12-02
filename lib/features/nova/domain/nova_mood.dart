/// Estados de ánimo de NOVA. Cada uno se conectará a eventos reales de la app.
enum NovaMood {
  welcome('saludando'),
  curiosity('con curiosidad'),
  joy('contenta'),
  celebration('celebrando'),
  focus('concentrada'),
  confusion('con confusión amistosa'),
  hint('dando una pista'),
  encouragement('animándote'),
  rest('descansando'),
  surprise('sorprendida'),
  levelUp('celebrando un nuevo nivel'),
  streakRisk('preocupada por tu racha'),
  achievement('celebrando un logro');

  const NovaMood(this.label);

  /// Descripción en español para lectores de pantalla.
  final String label;
}