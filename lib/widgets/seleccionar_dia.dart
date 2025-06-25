import 'package:flutter/material.dart';

/// Widget personalizado para seleccionar un día de una lista desplegable.
///
/// Parámetros:
/// - selectedDay: día seleccionado actualmente (puede ser nulo).
/// - days: lista de opciones de días disponibles para seleccionar.
/// - onChanged: callback que se llama cuando el usuario cambia la selección.
class DaySelector extends StatelessWidget {
  final String? selectedDay;
  final List<String> days;
  final Function(String?) onChanged;
  const DaySelector({
    required this.selectedDay,
    required this.days,
    required this.onChanged,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      decoration: const InputDecoration(
        labelText: 'Día:',
        border: OutlineInputBorder(),
      ),
      value: selectedDay, // Valor seleccionado actualmente
      items:
          days.map((String day) {
            return DropdownMenuItem<String>(
              value: day, // Valor de la opción
              child: Text(day), // Texto que se muestra
            );
          }).toList(),
      onChanged: onChanged, // Función que se ejecuta al cambiar selección
    );
  }
}
