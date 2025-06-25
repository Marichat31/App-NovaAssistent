import 'package:asistent_asistencia/screens/help_screen.dart';
import 'package:asistent_asistencia/screens/icons_dart/calendar_screen.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// Un AppBar personalizado que puede mostrar un título, la fecha actual,
/// un botón de retroceso, y acciones como el acceso al calendario o ayuda.
///
/// Esta barra superior está diseñada para usarse en distintas pantallas de la app,
/// y puede mostrar u ocultar elementos según sea necesario.
///
/// Ejemplo de uso:
/// CustomAppBar(title: "Inicio", showBackButton: false, showActions: true)
///
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  /// Título que se mostrará en la AppBar. Si no se proporciona, se muestra la fecha actual.
  final String? title;

  /// Determina si se debe mostrar el botón de retroceso en la parte izquierda.
  final bool showBackButton;

  /// Determina si se deben mostrar los botones de calendario y ayuda en la parte derecha.
  final bool showActions;

  /// Constructor del widget CustomAppBar.
  ///
  /// Todos los parámetros son opcionales. Por defecto:
  /// showBackButton es false
  /// showActions es true
  const CustomAppBar({
    Key? key,
    this.title,
    this.showBackButton = false,
    this.showActions = true,
  }) : super(key: key);

  /// Define el tamaño preferido de la AppBar,requerido por PreferredSizeWidget.
  @override
  Size get preferredSize => const Size.fromHeight(80);

  @override
  Widget build(BuildContext context) {
    final DateTime now = DateTime.now();
    final String formattedDate = DateFormat('dd/MM/yyyy').format(now);

    return AppBar(
      backgroundColor: Theme.of(context).colorScheme.primary,

      // Botón a la izquierda (retroceso o menú).
      leading: Padding(
        padding: const EdgeInsets.only(top: 10),
        child:
            showBackButton
                ? IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () => Navigator.of(context).pop(),
                )
                : Builder(
                  builder:
                      (context) => IconButton(
                        icon: const Icon(Icons.menu, color: Colors.white),
                        onPressed: () => Scaffold.of(context).openDrawer(),
                      ),
                ),
      ),

      // Título o fecha actual.
      title: Padding(
        padding: const EdgeInsets.only(top: 10),
        child: Text(
          title ?? formattedDate,
          style: const TextStyle(color: Colors.white, fontSize: 20),
        ),
      ),

      // Botones de acción a la derecha (calendario y ayuda).
      actions:
          showActions
              ? [
                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: IconButton(
                    icon: const Icon(
                      Icons.calendar_month_rounded,
                      color: Colors.white,
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const PantallaConCalendario(),
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: IconButton(
                    icon: const Icon(Icons.help_outline, color: Colors.white),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const HelpScreen(),
                        ),
                      );
                    },
                  ),
                ),
              ]
              : [],
    );
  }
}
