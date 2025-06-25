import 'package:flutter/material.dart';

/// Un widget decorativo que proporciona un fondo de imagen para la pantalla de login.
///
/// Este widget cubre todo el contenedor con una imagen de fondo usando la ruta:
/// `'assets/imagenes/fondo_login.png'`.
///
/// La imagen se ajusta completamente al tamaño disponible utilizando `BoxFit.cover`,
/// lo que asegura que no se deforme y llene toda la pantalla.
///
class LoginBackground extends StatelessWidget {
  /// Constructor del widget LoginBackground.
  const LoginBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/imagenes/fondo_login.png'),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
