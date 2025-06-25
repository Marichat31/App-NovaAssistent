import 'package:flutter/material.dart';
import 'package:asistent_asistencia/models/modelo.dart';

class CardClase extends StatelessWidget {
  final Horario2 horario;
  final int index;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  CardClase({
    required this.horario,
    required this.index,
    this.onEdit,
    this.onDelete,
  });

  final List<Color> colores = [
    Colors.red.shade400,
    Colors.orange.shade400,
    Colors.yellow.shade400,
    Colors.green.shade400,
    Colors.blue.shade400,
    Colors.indigo.shade400,
    Colors.purple.shade400,
    Colors.grey.shade400,
  ];

  @override
  Widget build(BuildContext context) {
    final color = colores[index % colores.length];
    return Container(
      margin: EdgeInsets.symmetric(vertical: 5.0, horizontal: 5),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Padding(
        padding: EdgeInsets.all(12.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              flex: 1,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${horario.horaInicio.format(context)}',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16.0,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    '${horario.horaFin.format(context)}',
                    style: TextStyle(fontSize: 12.0, color: Colors.white70),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    horario.materia,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18.0,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    horario.dia,
                    style: TextStyle(fontSize: 14.0, color: Colors.white70),
                  ),
                ],
              ),
            ),
            Row(
              children: [
                IconButton(
                  icon: Icon(Icons.edit, color: Colors.white),
                  tooltip: 'Editar',
                  onPressed: onEdit,
                ),
                IconButton(
                  icon: Icon(Icons.delete, color: Colors.white),
                  tooltip: 'Eliminar',
                  onPressed: onDelete,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
