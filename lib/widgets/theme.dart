import 'package:flutter/material.dart';

/// Proveedor de tema que controla si la aplicación está en modo oscuro o claro.
///
/// Extiende ChangeNotifier para notificar a los widgets que escuchan cuando cambia el tema.
///
class ThemeProvider extends ChangeNotifier {
  bool _isDark = false; // Estado privado que indica si el tema es oscuro
  bool get isDark => _isDark;

  /// Getter que retorna el tema actual (oscuro o claro) basado en _isDark
  ThemeData get currentTheme => _isDark ? ThemeData.dark() : ThemeData.light();

  /// Cambia el tema y notifica a los oyentes para que se actualicen
  ///
  /// [isOn]: valor booleano que indica si se activa el modo oscuro (true) o claro (false)
  void toggleTheme(bool isOn) {
    _isDark = isOn;
    notifyListeners(); // Notifica cambios para que la UI se refresque
  }
}
