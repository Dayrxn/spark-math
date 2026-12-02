/// Error de autenticación con mensaje listo para mostrar al usuario.
class AuthFailure implements Exception {
  const AuthFailure(this.message);

  final String message;

  static const notConfigured = AuthFailure(
    'Firebase aún no está configurado en este proyecto. '
    'Ejecuta "flutterfire configure" y vuelve a abrir la app.',
  );

  static const unknown = AuthFailure(
    'Ocurrió un problema inesperado. Inténtalo de nuevo en unos minutos.',
  );

  factory AuthFailure.fromCode(String code) {
    return AuthFailure(switch (code) {
      'invalid-email' => 'Ese correo no es válido.',
      'user-disabled' => 'Esta cuenta está deshabilitada.',
      'user-not-found' ||
      'wrong-password' ||
      'invalid-credential' =>
        'Correo o contraseña incorrectos.',
      'email-already-in-use' => 'Ya existe una cuenta con ese correo.',
      'weak-password' => 'La contraseña es muy débil. Usa una más larga.',
      'too-many-requests' =>
        'Demasiados intentos. Espera unos minutos antes de volver a intentar.',
      'network-request-failed' =>
        'Sin conexión. Revisa tu internet e inténtalo otra vez.',
      'operation-not-allowed' =>
        'El acceso con correo y contraseña no está habilitado en Firebase.',
      'requires-recent-login' =>
        'Por seguridad, vuelve a iniciar sesión para hacer este cambio.',
      _ => 'No se pudo completar la acción. Inténtalo de nuevo.',
    });
  }
}