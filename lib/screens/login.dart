import 'package:flutter/material.dart';
import 'package:asistent_asistencia/controllers/login_controller.dart';
import 'package:asistent_asistencia/screens/custom_app/login/login_widgets.dart';

/// Pantalla de inicio de sesión que muestra un fondo personalizado
/// y un formulario de login centrado.
///
/// Esta pantalla usa el controlador `LoginController` para manejar
/// la lógica del formulario y las acciones del usuario.
class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  /// Controlador encargado de manejar la lógica del login.
  final LoginController _controller = LoginController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Stack permite colocar el fondo detrás del formulario
      body: Stack(
        children: [
          /// Widget decorativo del fondo del login
          LoginBackground(),

          /// El formulario de login aparece centrado en la pantalla
          Center(child: LoginForm(controller: _controller)),
        ],
      ),
    );
  }

  /// Limpia el controlador cuando la pantalla se elimina de la memoria
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
