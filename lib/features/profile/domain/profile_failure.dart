class ProfileFailure implements Exception {
  const ProfileFailure(this.message);

  final String message;

  static const notConfigured = ProfileFailure(
    'Firebase aún no está configurado, así que no se puede guardar el perfil.',
  );

  factory ProfileFailure.fromCode(String code) {
    return ProfileFailure(switch (code) {
      'permission-denied' =>
        'Firestore rechazó el guardado. Comprueba que publicaste las reglas '
            'nuevas de firestore.rules.',
      'unavailable' || 'deadline-exceeded' =>
        'Sin conexión. Revisa tu internet e inténtalo otra vez.',
      _ => 'No se pudieron guardar tus preferencias. Inténtalo de nuevo.',
    });
  }
}