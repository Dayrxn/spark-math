import 'package:dayronxd/features/mascot/domain/mascot_mood.dart';
import 'package:dayronxd/features/progress/domain/progress_metrics.dart';

/// Mensaje de la mascota según el avance de la unidad. La mascota solo aparece
/// donde aporta: orientar al empezar y reaccionar al progreso.
({MascotMood mood, String message}) unitMascotMessage(UnitProgress progress) {
  if (progress.isComplete) {
    return (
      mood: MascotMood.achievement,
      message: 'Completaste la Unidad 1. Dominas el concepto de función, su notación, el dominio, las rectas, '
          'las transformaciones y la lectura de gráficas.',
    );
  }
  if (!progress.hasStarted) {
    return (
      mood: MascotMood.curiosity,
      message: 'Aquí empieza tu recorrido por las funciones. Empieza por «Concepto de función»; '
          'yo estaré cerca para darte pistas.',
    );
  }
  final accuracy = progress.accuracy;
  if (accuracy != null && accuracy >= 0.7) {
    return (
      mood: MascotMood.happy,
      message: 'Vas muy bien: ${(accuracy * 100).round()} % de aciertos. Sigue con la siguiente lección.',
    );
  }
  return (
    mood: MascotMood.encouragement,
    message: 'Cada intento cuenta. Si un ejercicio se resiste, repasa la lección y usa las pistas.',
  );
}
