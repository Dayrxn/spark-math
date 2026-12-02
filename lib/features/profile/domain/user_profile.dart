/// Programa de Matemáticas del IB.
enum MathProgram {
  aa('aa', 'Análisis y Enfoques', 'Álgebra, funciones, cálculo y razonamiento matemático.'),
  ai('ai', 'Aplicaciones e Interpretación', 'Modelización, estadística y uso de tecnología.');

  const MathProgram(this.id, this.title, this.description);

  /// Valor guardado en Firestore (las reglas aceptan solo 'aa' y 'ai').
  final String id;
  final String title;
  final String description;

  static MathProgram? fromId(String? id) {
    for (final value in values) {
      if (value.id == id) return value;
    }
    return null;
  }
}

/// Nivel del curso.
enum MathLevel {
  sl('sl', 'Nivel Medio (NM)', 'Contenido esencial del curso.'),
  hl('hl', 'Nivel Superior (NS)', 'Mayor profundidad y temas adicionales.');

  const MathLevel(this.id, this.title, this.description);

  /// Valor guardado en Firestore (las reglas aceptan solo 'sl' y 'hl').
  final String id;
  final String title;
  final String description;

  static MathLevel? fromId(String? id) {
    for (final value in values) {
      if (value.id == id) return value;
    }
    return null;
  }
}

/// Metas diarias permitidas (en minutos). Deben coincidir con firestore.rules.
abstract final class DailyGoal {
  static const options = [5, 10, 15, 20];

  static String label(int minutes) => switch (minutes) {
        5 => 'Relajado',
        10 => 'Constante',
        15 => 'Exigente',
        20 => 'Intenso',
        _ => 'Personalizado',
      };
}

/// Perfil del usuario (documento users/{uid}).
/// xp, level, coins y currentStreak son de solo lectura para el cliente.
class UserProfile {
  const UserProfile({
    required this.uid,
    required this.displayName,
    required this.onboardingCompleted,
    this.program,
    this.courseLevel,
    this.dailyGoalMinutes,
    this.avatarId,
    this.xp = 0,
    this.level = 1,
    this.coins = 0,
    this.currentStreak = 0,
    this.createdAt,
  });

  final String uid;
  final String displayName;
  final bool onboardingCompleted;
  final MathProgram? program;
  final MathLevel? courseLevel;
  final int? dailyGoalMinutes;
  final String? avatarId;
  final int xp;
  final int level;
  final int coins;
  final int currentStreak;
  final DateTime? createdAt;
}