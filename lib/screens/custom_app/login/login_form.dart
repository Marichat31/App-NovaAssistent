import 'package:flutter/material.dart';
import 'package:asistent_asistencia/controllers/login_controller.dart';

/// Un formulario de inicio de sesión que solicita el nombre del usuario.
///
/// Este widget presenta un mensaje de bienvenida, un ícono representativo del usuario,
/// un campo de texto para ingresar el nombre, y un botón para enviar la información.
///
/// El controlador LoginController se encarga de manejar la lógica del nombre ingresado.
///
class LoginForm extends StatelessWidget {
  /// Controlador que gestiona el nombre ingresado y su almacenamiento.
  final LoginController controller;

  /// Constructor del widget LoginForm.
  ///
  /// Requiere un LoginController para controlar la entrada de texto.
  const LoginForm({Key? key, required this.controller}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '¡Bienvenido a NovaAsistent!',
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 40),
          const Icon(
            Icons.account_circle_outlined,
            size: 150,
            color: Colors.white,
          ),
          const SizedBox(height: 20),
          _buildNameField(context),
          const SizedBox(height: 30),
          _buildSubmitButton(context),
        ],
      ),
    );
  }

  /// Crea el campo de texto donde el usuario ingresa su nombre.
  Widget _buildNameField(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.8,
      child: TextField(
        controller: controller.nameController,
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          labelText: 'Ingresa tu nombre',
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 16,
          ),
        ),
      ),
    );
  }

  /// Crea el botón de envío que guarda el nombre utilizando el controlador.
  Widget _buildSubmitButton(BuildContext context) {
    return ElevatedButton(
      onPressed: () => controller.saveName(context),
      style: ElevatedButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: const Color(0xFF00a684),
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      ),
      child: const Text('HECHO', style: TextStyle(fontSize: 18)),
    );
  }
}
