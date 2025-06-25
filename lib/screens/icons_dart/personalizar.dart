import 'package:asistent_asistencia/screens/custom_app/custom_app_bar.dart';
import 'package:asistent_asistencia/widgets/theme.dart';
import 'package:flutter/material.dart';
// Importa el paquete Provider, que permite acceder al estado global (como el tema).
import 'package:provider/provider.dart';

// Clase sin estado que representa la pantalla para personalizar el tema.
class Personalizar extends StatelessWidget {
  const Personalizar({super.key});

  @override
  Widget build(BuildContext context) {
    // Accede al proveedor del tema actual (claro u oscuro).
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: CustomAppBar(
        title: 'Personalizar',
        showBackButton: true,
        showActions: false,
      ),

      body: Padding(
        padding: EdgeInsets.only(top: 28.0),

        // Interruptor en forma de lista para activar/desactivar el modo oscuro.
        child: SwitchListTile(
          title: const Text('Modo oscuro'),
          value: themeProvider.isDark, // Estado actual del modo oscuro.
          onChanged: (value) {
            // Cambia el tema cuando el usuario activa o desactiva el switch.
            themeProvider.toggleTheme(value);
          },

          secondary: Icon(
            themeProvider.isDark ? Icons.dark_mode : Icons.light_mode,
          ),
        ),
      ),
    );
  }
}
