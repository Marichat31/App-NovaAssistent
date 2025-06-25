import 'package:asistent_asistencia/database/db.dart';
import 'package:asistent_asistencia/models/reminder.dart';
import 'package:asistent_asistencia/services/notifications_services.dart';

/// Guarda un recordatorio en la base de datos y programa una notificación para el mismo.
///
/// Inserta el recordatorio en la base de datos.
/// Programa una notificación a las 9:00 AM del día seleccionado.
/// Usa un ID único para diferenciar las notificaciones de recordatorios.
Future<void> guardarRecordatorio({
  required Reminder nuevoRecordatorio,
  required DateTime selectedDate,
  required String descripcion,
}) async {
  // Insertar el recordatorio en la base de datos.
  final reminderId = await DBHelper.insertarRecordatorio(nuevoRecordatorio);

  // Definir la hora específica para la notificación: 9:00 AM del día elegido.
  final notificationDate = DateTime(
    selectedDate.year,
    selectedDate.month,
    selectedDate.day,
    9, // Hora fija para recordatorios
    0, // Minutos
  );

  // Programar una notificación local para recordar al usuario
  await Notifications.mostrarNotificacionSchedule(
    id:
        reminderId! +
        20000, // Se suma 20000 para evitar colisiones con IDs de clases
    titulo: '📌 Recordatorio del día',
    body: descripcion,
    scheduleDate: notificationDate,
    payload:
        'reminder_$reminderId', // Para manejar eventos cuando se toca la notificación
  );
}
