/// Validadores de formularios. Devuelven `null` si el valor es válido.
abstract final class Validators {
  static final RegExp _email = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]{2,}$');

  static String? email(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Escribe tu correo electrónico.';
    if (!_email.hasMatch(v)) return 'Ese correo no parece válido.';
    return null;
  }

  static String? password(String? value) {
    final v = value ?? '';
    if (v.isEmpty) return 'Escribe una contraseña.';
    if (v.length < 8) return 'Usa al menos 8 caracteres.';
    if (!RegExp(r'[A-Za-z]').hasMatch(v)) return 'Incluye al menos una letra.';
    if (!RegExp(r'\d').hasMatch(v)) return 'Incluye al menos un número.';
    return null;
  }

  static String? loginPassword(String? value) {
    if (value == null || value.isEmpty) return 'Escribe tu contraseña.';
    return null;
  }

  static String? confirmPassword(String? value, String original) {
    if (value == null || value.isEmpty) return 'Repite tu contraseña.';
    if (value != original) return 'Las contraseñas no coinciden.';
    return null;
  }

  static String? displayName(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Escribe cómo quieres que te llamemos.';
    if (v.length < 2) return 'Usa al menos 2 caracteres.';
    if (v.length > 40) return 'Máximo 40 caracteres.';
    return null;
  }
}