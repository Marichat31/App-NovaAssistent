/// Modelo de datos que representa un recordatorio o nota programada.
///
/// Este modelo se utiliza para almacenar recordatorios personalizados
/// que el usuario desea guardar con una fecha específica.
///
/// Asociado a la tabla `recordatorios` en la base de datos SQLite.
class Reminder {
  /// Identificador único del recordatorio (clave primaria).
  int? id;

  /// Texto o descripción del recordatorio.
  String recordatorio;

  /// Fecha del recordatorio en formato de texto.
  String fecha;

  /// Constructor del modelo Reminder.
  Reminder({this.id, required this.recordatorio, required this.fecha});

  /// Convierte este objeto en un mapa para su almacenamiento en SQLite.
  Map<String, dynamic> toMap() {
    return {'id': id, 'recordatorio': recordatorio, 'fecha': fecha};
  }

  /// Crea una instancia de Reminder a partir de un mapa extraído de la base de datos.
  factory Reminder.fromMap(Map<String, dynamic> map) {
    return Reminder(
      id: map['id'],
      recordatorio: map['recordatorio'],
      fecha: map['fecha'],
    );
  }
}
