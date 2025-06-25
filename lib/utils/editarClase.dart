import 'package:flutter/material.dart';
import 'package:asistent_asistencia/models/modelo.dart';
import 'package:asistent_asistencia/database/db.dart';

/// Muestra un diálogo para editar un objeto Horario2.
///
/// Recibe el contexto actual y un objeto `Horario2` para editar.
/// Devuelve un objeto `Horario2` actualizado si el usuario guarda los cambios,
/// o `null` si cancela la edición.
Future<Horario2?> editarHorarioDialog(
  BuildContext context,
  Horario2 horario,
) async {
  // Controladores para editar los campos de texto, inicializados con valores actuales
  final materiaController = TextEditingController(text: horario.materia);
  final diaController = TextEditingController(text: horario.dia);

  // Variables para almacenar las horas de inicio y fin, inicializadas con los valores actuales
  TimeOfDay horaInicio = horario.horaInicio;
  TimeOfDay horaFin = horario.horaFin;

  // Función para mostrar selector de hora para la hora de inicio
  Future<void> pickHoraInicio() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: horaInicio,
    );
    if (picked != null) {
      horaInicio = picked;
    }
  }

  // Función para mostrar selector de hora para la hora de fin
  Future<void> pickHoraFin() async {
    final picked = await showTimePicker(context: context, initialTime: horaFin);
    if (picked != null) {
      horaFin = picked;
    }
  }

  // Mostrar el diálogo con los campos para editar materia, día, hora de inicio y hora fin
  final result = await showDialog<bool>(
    context: context,
    builder:
        (context) => AlertDialog(
          title: Text('Editar Horario'),
          content: StatefulBuilder(
            builder:
                (context, setState) => SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextField(
                        controller: materiaController,
                        decoration: InputDecoration(labelText: 'Materia'),
                      ),
                      TextField(
                        controller: diaController,
                        decoration: InputDecoration(labelText: 'Día'),
                      ),
                      Row(
                        children: [
                          Text('Inicio: ${horaInicio.format(context)}'),
                          TextButton(
                            onPressed: () async {
                              await pickHoraInicio();
                              setState(() {});
                            },
                            child: Text('Cambiar'),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Text('Fin: ${horaFin.format(context)}'),
                          TextButton(
                            onPressed: () async {
                              await pickHoraFin();
                              setState(
                                () {},
                              ); // Actualiza la UI para mostrar la nueva hora
                            },
                            child: Text('Cambiar'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text('Guardar'),
            ),
          ],
        ),
  );

  // Si el usuario guardó los cambios (resultado true)
  if (result == true) {
    // Crear un nuevo objeto Horario2 con los datos actualizados
    final horarioEditado = Horario2(
      id: horario.id,
      materia: materiaController.text,
      dia: diaController.text,
      horaInicio: horaInicio,
      horaFin: horaFin,
    );

    // Actualizar el horario en la base de datos
    await DBHelper.actualizarHorario(horarioEditado);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Horario actualizado')));
    // Retornar el horario editado
    return horarioEditado;
  }
  return null;
}
