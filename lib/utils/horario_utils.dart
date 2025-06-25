import 'package:flutter/material.dart';

/// Valida que la hora de fin sea estrictamente posterior a la hora de inicio.
/// Parámetros:
/// - hora de inicio (TimeOfDay).
/// - hora de fin (TimeOfDay).
bool validarHoras(TimeOfDay inicio, TimeOfDay fin) {
  // Si la hora de fin es menor que la hora de inicio, es inválido
  if (fin.hour < inicio.hour ||
      // Si las horas son iguales, pero los minutos de fin son menores o iguales a inicio, es inválido
      (fin.hour == inicio.hour && fin.minute <= inicio.minute)) {
    return false;
  }
  // En cualquier otro caso, la hora de fin es válida (posterior a inicio)
  return true;
}
