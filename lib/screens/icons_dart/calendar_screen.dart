import 'package:flutter/material.dart';
import 'package:asistent_asistencia/screens/custom_app/custom_app_bar.dart';
import 'package:table_calendar/table_calendar.dart';

// Declara un widget sin estado (StatelessWidget) llamado PantallaConCalendario.
class PantallaConCalendario extends StatelessWidget {
  // Constructor constante.
  const PantallaConCalendario({super.key});

  // Método que construye la interfaz de usuario.
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Usa una AppBar personalizada, con botón de retroceso y sin íconos adicionales.
      appBar: const CustomAppBar(
        title: 'Calendario',
        showBackButton: true,
        showActions: false,
      ),

      // El cuerpo de la pantalla.
      body: Padding(
        padding: const EdgeInsets.all(16.0),

        // Calendario principal usando TableCalendar.
        child: TableCalendar(
          locale: 'es', // Idioma del calendario: español.
          // Configura el estilo del encabezado del calendario.
          headerStyle: HeaderStyle(
            formatButtonVisible: false,
            titleCentered: true,
          ),

          focusedDay:
              DateTime.now(), // Día que estará enfocado al abrir el calendario.
          firstDay: DateTime(2000),
          lastDay: DateTime(2100),
        ),
      ),
    );
  }
}
