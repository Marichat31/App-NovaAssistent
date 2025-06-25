import 'package:flutter/material.dart';
import 'package:asistent_asistencia/models/reminder.dart';
import 'package:intl/intl.dart';

/// Widget que muestra una lista de recordatorios (Reminder) en forma de tarjetas.
/// Permite eliminar recordatorios a través de un callback proporcionado.

class ReminderList extends StatelessWidget {
  final List<Reminder> reminders;
  final Function(Reminder) onDelete;

  const ReminderList({
    Key? key,
    required this.reminders,
    required this.onDelete,
  }) : super(key: key);

  /// Intenta convertir una cadena fecha un objeto DateTime.
  ///
  /// Primero intenta parsear en formato ISO, si falla intenta con formato 'dd/MM/yyyy'.
  /// Si ambos fallan, retorna null.
  DateTime? parseFecha(String fecha) {
    try {
      return DateTime.parse(fecha);
    } catch (_) {
      try {
        return DateFormat('dd/MM/yyyy').parse(fecha);
      } catch (_) {
        return null;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Si la lista está vacía, muestra un mensaje centrado
    if (reminders.isEmpty) {
      return Center(child: Text("Sin recordatorios"));
    }

    // Construye una lista desplazable de recordatorios
    return ListView.builder(
      itemCount: reminders.length,
      itemBuilder: (context, index) {
        final reminder = reminders[index];

        return Card(
          color: Theme.of(context).cardColor,
          margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: ListTile(
            leading: Icon(Icons.alarm, color: Colors.blue),
            title: Text(reminder.recordatorio),
            subtitle: Text(() {
              // Debug: imprime la fecha recibida en consola
              print('Fecha recibida: ${reminder.fecha}');
              // Intenta parsear la fecha
              final fechaDT = parseFecha(reminder.fecha);
              if (fechaDT != null) {
                // Formatea la fecha a un string legible en español
                return DateFormat('EEEE, d MMMM yyyy', 'es_ES').format(fechaDT);
              } else {
                return 'Fecha inválida';
              }
            }()),

            // Botón para eliminar el recordatorio, llama al callback onDelete
            trailing: IconButton(
              icon: Icon(Icons.delete, color: Colors.red),
              onPressed: () => onDelete(reminder),
            ),
          ),
        );
      },
    );
  }
}
