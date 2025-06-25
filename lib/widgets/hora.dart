import 'package:flutter/material.dart';

/// Widget personalizado que muestra la hora seleccionada (inicio o fin)
/// y permite al usuario cambiarla mediante un selector de hora.

class HoraPicker extends StatelessWidget {
  final TimeOfDay horaSeleccionada;
  final Function(TimeOfDay) onHoraSeleccionada;
  final bool esHoraInicio;

  const HoraPicker({
    required this.horaSeleccionada,
    required this.onHoraSeleccionada,
    required this.esHoraInicio,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            '${esHoraInicio ? 'Hora de inicio' : 'Hora de fin'}: ${horaSeleccionada.format(context)}',
            style: const TextStyle(fontSize: 16),
          ),
        ),

        // Botón para abrir el selector de hora
        ElevatedButton(
          onPressed: () async {
            // Mostrar diálogo para seleccionar la hora
            final TimeOfDay? horaNueva = await showTimePicker(
              context: context,
              initialTime: horaSeleccionada,
            );

            // Si el usuario seleccionó una hora (no canceló), llamar callback con la nueva hora
            if (horaNueva != null) {
              onHoraSeleccionada(horaNueva);
            }
          },

          // Estilos personalizados del botón
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF00a684),
            foregroundColor: Colors.white,
          ),
          child: const Text('Seleccionar'),
        ),
      ],
    );
  }
}
