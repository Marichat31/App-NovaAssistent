import 'package:flutter/material.dart';

/// Modelo de datos que representa un horario o una clase
///
/// Este modelo se utiliza para almacenar la información de una materia o clase
/// en un día y hora específicos.
///
/// Asociado a la tabla `horarios` en la base de datos SQLite.
class Horario2 {
  /// Identificador único del horario (clave primaria).
  final int? id;

  /// Nombre de la materia o clase.
  final String materia;

  /// Día de la semana en que se imparte la clase (por ejemplo: "Lunes").
  final String dia;

  /// Hora de inicio de la clase, representada como TimeOfDay.
  final TimeOfDay horaInicio;

  /// Hora de finalización de la clase, representada como TimeOfDay.
  final TimeOfDay horaFin;

  /// Constructor del modelo [Horario2].
  Horario2({
    this.id,
    required this.materia,
    required this.dia,
    required this.horaInicio,
    required this.horaFin,
  });

  /// Convierte este objeto en un mapa para su almacenamiento en SQLite.
  ///
  /// La hora se convierte a formato de texto `'HH:mm'`.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'materia': materia,
      'dia': dia,
      'hora_inicio': '${horaInicio.hour}:${horaInicio.minute}',
      'hora_fin': '${horaFin.hour}:${horaFin.minute}',
    };
  }

  /// Crea una instancia de Horario2 a partir de un mapa extraído de la base de datos.
  ///
  /// Convierte las horas almacenadas en texto `'HH:mm'` a objetos [TimeOfDay].
  factory Horario2.fromMap(Map<String, dynamic> map) {
    final inicio = (map['hora_inicio'] as String).split(':');
    final fin = (map['hora_fin'] as String).split(':');

    return Horario2(
      id: map['id'],
      materia: map['materia'],
      dia: map['dia'],
      horaInicio: TimeOfDay(
        hour: int.parse(inicio[0]),
        minute: int.parse(inicio[1]),
      ),
      horaFin: TimeOfDay(hour: int.parse(fin[0]), minute: int.parse(fin[1])),
    );
  }
}
