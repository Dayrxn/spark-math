import 'package:material_ui/material_ui.dart';

import 'package:dayronxd/features/mascot/domain/mascot_mood.dart';
import 'package:dayronxd/features/mascot/presentation/mascot_view.dart';
import 'package:dayronxd/features/nova/domain/nova_mood.dart';

/// Compatibilidad: NOVA fue reemplazada por Vector, el gatito ciborg.
/// `NovaWidget` y `NovaSpeech` conservan su API para que las pantallas existentes
/// (onboarding, autenticación...) muestren a la nueva mascota sin cambios.
/// El código nuevo debe usar `MascotView` y `MascotBubble` directamente.
MascotMood mascotMoodFor(NovaMood mood) => switch (mood) {
      NovaMood.welcome => MascotMood.idle,
      NovaMood.curiosity => MascotMood.curiosity,
      NovaMood.joy => MascotMood.happy,
      NovaMood.celebration => MascotMood.celebration,
      NovaMood.focus => MascotMood.focus,
      NovaMood.confusion => MascotMood.confused,
      NovaMood.hint => MascotMood.hint,
      NovaMood.encouragement => MascotMood.encouragement,
      NovaMood.rest => MascotMood.sleep,
      NovaMood.surprise => MascotMood.surprise,
      NovaMood.levelUp => MascotMood.celebration,
      NovaMood.streakRisk => MascotMood.encouragement,
      NovaMood.achievement => MascotMood.achievement,
    };

class NovaWidget extends StatelessWidget {
  const NovaWidget({super.key, this.mood = NovaMood.welcome, this.size = 160});

  final NovaMood mood;
  final double size;

  @override
  Widget build(BuildContext context) =>
      MascotView(mood: mascotMoodFor(mood), size: size);
}

class NovaSpeech extends StatelessWidget {
  const NovaSpeech({
    super.key,
    required this.message,
    this.mood = NovaMood.welcome,
    this.novaSize = 96,
  });

  final String message;
  final NovaMood mood;
  final double novaSize;

  @override
  Widget build(BuildContext context) => MascotBubble(
        message: message,
        mood: mascotMoodFor(mood),
        size: novaSize,
      );
}
