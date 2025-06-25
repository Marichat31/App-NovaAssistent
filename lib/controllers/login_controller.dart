import 'package:flutter/material.dart';
import 'package:asistent_asistencia/screens/on_boarding.dart';

/// Controlador para gestionar la lógica del inicio de sesión (pantalla de bienvenida).
///
/// Controla el campo de texto para el nombre.
/// Valida que el nombre no esté vacío antes de avanzar.
/// Navega a la pantalla de Onboarding si todo está correcto.
/// Muestra un mensaje de error si el campo está vacío.
class LoginController {
  /// Controlador del campo de texto donde el usuario escribe su nombre.
  final TextEditingController nameController = TextEditingController();

  /// Guarda el nombre del usuario y navega a la pantalla de Onboarding.
  ///
  /// Si el nombre está vacío, muestra un mensaje de error.
  void saveName(BuildContext context) {
    final name = nameController.text.trim(); // Elimina espacios en blanco

    if (name.isNotEmpty) {
      // Si el nombre no está vacío, redirige a la pantalla de Onboarding.
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => OnboardingScreen(name: name)),
      );
    } else {
      // Muestra un mensaje si no se ingresó un nombre.
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor, ingresa tu nombre')),
      );
    }
  }

  /// Libera los recursos del controlador cuando ya no se necesita.
  void dispose() {
    nameController.dispose();
  }
}
