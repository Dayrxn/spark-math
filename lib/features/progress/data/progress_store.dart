import 'package:shared_preferences/shared_preferences.dart';

/// Almacenamiento local de texto por clave. Abstracción para poder probar sin plataforma.
abstract class ProgressStore {
  Future<String?> read(String key);
  Future<void> write(String key, String value);
}

/// Persistencia local real (localStorage en web, archivos en escritorio y móvil).
class SharedPreferencesProgressStore implements ProgressStore {
  @override
  Future<String?> read(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(key);
  }

  @override
  Future<void> write(String key, String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, value);
  }
}

/// Almacenamiento en memoria, para pruebas.
class MemoryProgressStore implements ProgressStore {
  final Map<String, String> values = {};

  @override
  Future<String?> read(String key) async => values[key];

  @override
  Future<void> write(String key, String value) async {
    values[key] = value;
  }
}
