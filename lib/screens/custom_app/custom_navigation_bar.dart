import 'package:flutter/material.dart';

/// CustomBottomNavBar es una barra de navegación inferior personalizada.
///
/// Muestra tres íconos con sus respectivas etiquetas:
/// - Agregar
/// - Lista de Asistencias
/// - Mios
/// El ítem actualmente seleccionado se resalta en blanco con fuente en negrita.
///
/// Parámetros:
/// currentIndex: índice del ítem actualmente seleccionado.
/// onTap: función callback que se ejecuta cuando un ítem es tocado, pasando su índice.
///

class CustomBottomNavBar extends StatelessWidget {
  /// Índice del ítem actualmente seleccionado.
  final int currentIndex;

  /// Función a ejecutar cuando se toca un ítem de la barra.
  final Function(int) onTap;

  /// Constructor del CustomBottomNavBar.
  CustomBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  /// Lista de ítems de la barra de navegación: ícono y etiqueta.
  final List<Map<String, dynamic>> items = [
    {'icon': Icons.add_card_outlined, 'label': 'Agregar'},
    {'icon': Icons.view_list_outlined, 'label': 'Lista de Asistencias'},
    {'icon': Icons.notifications, 'label': 'Mios'},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary,
        boxShadow: [BoxShadow(color: Color(0xFF00A684), blurRadius: 4)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        // Genera dinámicamente un widget por cada ítem del arreglo `items`
        children: List.generate(items.length, (idx) {
          // Verifica si el ítem actual está seleccionado comparando su índice con el índice activo.
          bool selected = currentIndex != -1 && idx == currentIndex;
          // Retorna un GestureDetector para detectar toques en cada ítem de la barra.
          return GestureDetector(
            onTap: () => onTap(idx),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  items[idx]['icon'], // Obtiene el ícono desde la lista `items`
                  size: 28,
                  color: selected ? Colors.white : Colors.white70,
                ),
                SizedBox(height: 4),
                Text(
                  items[idx]['label'], // Etiqueta del ítem desde la lista `items`
                  style: TextStyle(
                    color: selected ? Colors.white : Colors.white70,
                    fontSize: 12,
                    fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
