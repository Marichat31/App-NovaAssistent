// Importaciones necesarias para el funcionamiento del diálogo y la lógica de recordatorios
import 'package:asistent_asistencia/controllers/recordatorio_controller.dart';
import 'package:asistent_asistencia/models/reminder.dart';
import 'package:flutter/material.dart';
import 'package:asistent_asistencia/utils/event.dart';

/// Muestra un cuadro de diálogo para agregar un nuevo evento (recordatorio).
///
/// Este cuadro de diálogo permite al usuario ingresar una descripción para un evento
/// y guardarlo junto con una fecha previamente seleccionada.
///

Future<void> showAddEventDialog({
  required BuildContext context,
  required TextEditingController controller,
  required DateTime selectedDate,
  required Function(Event) onSave, // Nota: este callback no se usa actualmente
}) {
  return showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        scrollable: true,
        title: const Text('Registrar evento'),
        content: Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextField(
            controller: controller,
            decoration: const InputDecoration(
              labelText: 'Descripción del evento',
              border: OutlineInputBorder(),
            ),
          ),
        ),
        actions: [
          // Botón para guardar el evento
          ElevatedButton(
            onPressed: () async {
              final text =
                  controller.text.trim(); // Obtiene el texto sin espacios
              if (text.isNotEmpty) {
                // Crea una instancia de Reminder con los datos ingresados
                final nuevoRecordatorio = Reminder(
                  recordatorio: text,
                  fecha: selectedDate.toIso8601String(),
                );

                // Llama a la función para guardar el recordatorio en la base de datos
                await guardarRecordatorio(
                  nuevoRecordatorio: nuevoRecordatorio,
                  selectedDate: selectedDate,
                  descripcion: text,
                );

                controller.clear(); // Limpia el campo de texto
                Navigator.of(context).pop(); // Cierra el diálogo
              }
            },
            child: const Text('Guardar'),
          ),
          // Botón para cancelar el registro y cerrar el diálogo
          TextButton(
            onPressed: () {
              controller.clear(); // Limpia el campo de texto
              Navigator.of(context).pop(); // Cierra el diálogo
            },
            child: const Text('Cancelar'),
          ),
        ],
      );
    },
  );
}
