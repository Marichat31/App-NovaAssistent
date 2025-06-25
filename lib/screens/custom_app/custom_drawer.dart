import 'package:asistent_asistencia/screens/help_screen.dart';
import 'package:asistent_asistencia/screens/icons_dart/calificar.dart';
import 'package:asistent_asistencia/screens/icons_dart/personalizar.dart';
import 'package:asistent_asistencia/screens/notificaciones.dart';
import 'package:flutter/material.dart';

/// CustomDrawer es un menú lateral personalizado
///
/// Proporciona acceso rápido a diferentes secciones como:
/// Pantalla de inicio (cierra el drawer)
///
/// Este drawer utiliza los colores y estilos definidos en el ThemeData actual.
///
class CustomDrawer extends StatelessWidget {
  /// Constructor del drawer personalizado.
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          // Encabezado del drawer
          DrawerHeader(
            decoration: BoxDecoration(color: theme.colorScheme.primary),
            child: Text(
              'NovaAssistent',
              style: TextStyle(
                color: theme.appBarTheme.foregroundColor,
                fontSize: 24,
              ),
            ),
          ),

          // Opción: Inicio
          ListTile(
            leading: Icon(Icons.home, color: theme.listTileTheme.iconColor),
            title: const Text('Inicio'),
            onTap: () {
              Navigator.pop(context); // Solo cierra el drawer
            },
          ),

          // Opción: Notificaciones
          ListTile(
            leading: Icon(
              Icons.notifications,
              color: theme.listTileTheme.iconColor,
            ),
            title: const Text('Notificaciones'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => NotificacionScreen()),
              );
            },
          ),

          // Opción: Personalizar
          ListTile(
            leading: Icon(Icons.edit, color: theme.listTileTheme.iconColor),
            title: const Text('Personalizar'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Personalizar()),
              );
            },
          ),

          // Opción: Calificar la App
          ListTile(
            leading: Icon(Icons.star, color: theme.listTileTheme.iconColor),
            title: const Text('Califica la App'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Calificar()),
              );
            },
          ),
        ],
      ),
    );
  }
}
