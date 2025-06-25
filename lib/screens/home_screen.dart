import 'package:asistent_asistencia/screens/recordatorio_screen.dart';
import 'package:asistent_asistencia/screens/custom_app/custom_widgets.dart';
import 'package:asistent_asistencia/screens/custom_app/funcionalidad/nuevaversion.dart/add_horario.dart';
import 'package:asistent_asistencia/screens/historial_screen.dart';
import 'package:flutter/material.dart';

/// Página principal que contiene una AppBar personalizada,
/// un Drawer y una barra de navegación inferior con 3 opciones:
/// Agregar horario, ver historial, y recordatorios.
class SimpleAppBarPage extends StatefulWidget {
  @override
  _SimpleAppBarPageState createState() => _SimpleAppBarPageState();
}

class _SimpleAppBarPageState extends State<SimpleAppBarPage> {
  /// Índice del ítem seleccionado en el BottomNavigationBar
  int selectedIndex = -1;

  /// Maneja el cambio de pantalla cuando se toca un ítem de la barra inferior.
  void _onNavTap(int index) {
    setState(() {
      selectedIndex = index;

      // Navega a la pantalla correspondiente
      if (index == 0) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => AddHorario2()),
        );
      } else if (index == 1) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => HistorialScreen()),
        );
      } else if (index == 2) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => MyRecordatorioScreen()),
        );
      }
    });

    // Restablece el índice después de una breve pausa
    Future.delayed(Duration(milliseconds: 300), () {
      setState(() {
        selectedIndex = -1;
      });
    });
  }

  @override
  Widget build(BuildContext context) => DefaultTabController(
    length: 4, // Preparado para 4 pestañas si se usan tabs en un futuro
    child: Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: CustomAppBar(), // AppBar personalizada
      drawer: const CustomDrawer(), // Menú lateral
      body: buildPage(), // Contenido principal
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: selectedIndex,
        onTap: _onNavTap,
      ),
    ),
  );

  /// Contenido principal mostrado cuando no hay clases programadas.
  Widget buildPage() => Center(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'No hay clases programadas',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).textTheme.bodyMedium?.color,
          ),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 8),
        Text(
          'Prueba agregar nuevo horario',
          style: TextStyle(
            fontSize: 18,
            color: Theme.of(context).textTheme.bodyMedium?.color,
          ),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 30),
        Icon(
          Icons.add_card_outlined,
          size: 100,
          color:
              Theme.of(context).brightness == Brightness.light
                  ? Colors.teal
                  : Theme.of(context).colorScheme.primary,
        ),
      ],
    ),
  );
}
