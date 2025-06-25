/// Modelo de datos que representa un registro de asistencia para una clase.
///
/// Este modelo se utiliza para almacenar información relacionada con la
/// asistencia de una clase específica en una fecha determinada.
///
/// Asociado a la tabla `asistencias` de la base de datos SQLite.
class Asistencia {
  /// Identificador único de la asistencia (clave primaria en la tabla).
  int? id;

  /// ID del horario asociado (clave foránea que referencia a la tabla `horarios`).
  int idHorario;

  /// Fecha de la asistencia}
  String fecha;

  /// Estado de la asistencia (por ejemplo: 'Tomada', 'Olvidada').
  String estado;

  /// Constructor del modelo [Asistencia].
  Asistencia({
    this.id,
    required this.idHorario,
    required this.fecha,
    required this.estado,
  });

  /// Convierte este objeto en un mapa para su inserción en la base de datos.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'id_horario': idHorario,
      'fecha': fecha,
      'estado': estado,
    };
  }

  /// Crea una instancia de Asistencia a partir de un mapa obtenido de la base de datos.
  factory Asistencia.fromMap(Map<String, dynamic> map) {
    return Asistencia(
      id: map['id'],
      idHorario: map['id_horario'],
      fecha: map['fecha'],
      estado: map['estado'],
    );
  }
}
