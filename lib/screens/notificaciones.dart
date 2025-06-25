// Importaciones necesarias
import 'package:asistent_asistencia/screens/custom_app/custom_widgets.dart';
import 'package:flutter/material.dart';

/// Pantalla que representa la sección de "Notificaciones".
///
/// Actualmente esta pantalla solo muestra una AppBar personalizada,
/// pero está preparada para que se le agregue contenido en el futuro.
class NotificacionScreen extends StatefulWidget {
  const NotificacionScreen({
    super.key,
  }); // Constructor constante con clave opcional

  @override
  State<NotificacionScreen> createState() => _NotificacionScreenState();
}

/// Estado de la pantalla de notificaciones.
///
/// Aunque actualmente no contiene lógica compleja,
/// se usa `StatefulWidget` para facilitar agregar contenido dinámico más adelante.
class _NotificacionScreenState extends State<NotificacionScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar personalizada, reutilizable en toda la app
      appBar: CustomAppBar(
        title: 'Notificaciones',
        showBackButton: true,
        showActions: false,
      ),
    );
  }
}
