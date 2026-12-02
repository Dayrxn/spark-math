import 'dart:ui';

/// Tintas (colores) con nombre. Los valores concretos viven en MascotShapes.inkColors.
enum MascotInk {
  fur,
  furTone,
  furStripe,
  furInner,
  metal,
  metalShade,
  metalLine,
  housing,
  cavity,
  outline,
  navy,
  shadow,
  cyan,
  cyanSoft,
  cyanDim,
  blue,
  white,
  whisker,
  nose,
}

/// Zona de recorte: lado orgánico (pelaje), lado ciborg (metal) o la silueta completa.
enum MascotClip { none, fur, metal, sil }

/// Interpreta rutas SVG absolutas con los comandos M, L, C, Q y Z.
Path parseSvgPath(String d) {
  final path = Path();
  final tokens = RegExp(r'[MLCQZ]|-?\d*\.?\d+')
      .allMatches(d)
      .map((m) => m.group(0)!)
      .toList();
  var i = 0;
  double next() => double.parse(tokens[i++]);

  while (i < tokens.length) {
    final command = tokens[i++];
    switch (command) {
      case 'M':
        path.moveTo(next(), next());
      case 'L':
        path.lineTo(next(), next());
      case 'C':
        path.cubicTo(next(), next(), next(), next(), next(), next());
      case 'Q':
        path.quadraticBezierTo(next(), next(), next(), next());
      case 'Z':
        path.close();
    }
  }
  return path;
}

/// Una forma dibujable. Con [width] se traza; sin ella se rellena.
class MascotLayer {
  MascotLayer(
    String d,
    this.ink, {
    this.width,
    this.clip = MascotClip.none,
    this.pulse = false,
  }) : path = parseSvgPath(d);

  final Path path;
  final MascotInk ink;
  final double? width;
  final MascotClip clip;

  /// Si es true, su opacidad late suavemente (circuitos luminosos).
  final bool pulse;
}

/// Todo lo que cambia entre estados de ánimo.
class MascotMoodSpec {
  MascotMoodSpec({
    required this.face,
    required this.left,
    required this.right,
    required this.overlay,
    required this.blinks,
    required this.tilt,
  });

  /// Boca y cejas.
  final List<MascotLayer> face;

  /// Ojo orgánico (izquierda) y lente robótica (derecha).
  final List<MascotLayer> left;
  final List<MascotLayer> right;

  /// Símbolos sobre la cabeza (pensamiento, destellos, estrella...).
  final List<MascotLayer> overlay;

  /// Si los ojos parpadean en este estado (los ojos cerrados no).
  final bool blinks;

  /// Inclinación en grados (positivo = hacia la derecha).
  final double tilt;
}
