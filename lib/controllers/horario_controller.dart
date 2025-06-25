import 'package:asistent_asistencia/database/db.dart';
import 'package:asistent_asistencia/models/modelo.dart';
import 'package:asistent_asistencia/services/notifications_services.dart';

/// Guarda un nuevo horario en la base de datos y programa dos notificaciones.
///
/// *La primera notificación se muestra 5 minutos antes del inicio de la clase.
/// *La segunda se muestra justo a la hora de inicio para que el usuario confirme asistencia.
///
/// Parámetros:
/// *nuevoHorario: objeto que contiene los datos de la clase a guardar.
/// *horaNotificacion: hora en la que se debe mostrar el recordatorio previo.
/// *horaInicioDateTime: hora exacta de inicio de la clase.
/// *materia: nombre de la materia (usado en los mensajes de notificación).
Future<void> guardarHorario({
  required Horario2 nuevoHorario,
  required DateTime horaNotificacion,
  required DateTime horaInicioDateTime,
  required String materia,
}) async {
  // Se guarda el nuevo horario en la base de datos.
  // Retorna el ID generado automáticamente.
  final claseId = await DBHelper.insertarHorario(nuevoHorario);

  // Se programa la primera notificación: 5 minutos antes de la clase.
  // Esta sirve como recordatorio anticipado.
  await Notifications.mostrarNotificacionSchedule(
    id: claseId!, // Se asume que claseId no será null.
    titulo: '¡Clase de $materia en 5 minutos!',
    body: 'Recuerda marcar asistencia en Kabl',
    scheduleDate: horaNotificacion,
  );

  // Se programa la segunda notificación: justo a la hora de inicio de clase.
  // Esta notificación puede llevar un "payload" que identifique la materia
  // para acciones futuras (por ejemplo, abrir la app directamente a esa clase).
  await Notifications.mostrarNotificacionSchedule(
    id:
        claseId +
        10000, // Se suma 10000 para evitar colisión de ID con la anterior.
    titulo: '¡Es hora de $materia!',
    body: 'Presiona para confirmar tu asistencia',
    scheduleDate: horaInicioDateTime,
    payload: materia,
  );
}
