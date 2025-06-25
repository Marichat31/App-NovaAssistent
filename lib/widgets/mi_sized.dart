import 'package:asistent_asistencia/database/db.dart';
import 'package:asistent_asistencia/screens/mostrar_horario.dart';
import 'package:flutter/material.dart';

/// Widget que muestra un botón con tamaño fijo que al presionarlo
/// consulta la base de datos para obtener la lista de horarios y
/// navega a una pantalla que los muestra.
///
/// Si no hay horarios, muestra un mensaje de aviso.
class MySized extends StatelessWidget {
  const MySized({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 150,
      height: 200,
      child: ElevatedButton(
        onPressed: () async {
          final lista = await DBHelper.obtenerHorarios();
          if (lista.isEmpty) {
            // Muestra snackbar avisando que no hay horarios
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('No hay clases agregadas aún'),
                duration: Duration(seconds: 2),
              ),
            );
            return; // Termina la ejecución para no navegar
          }
          //Navegación a pantalla con lista de horarios ---
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ListaHorarios(horarios: lista),
            ),
          );
        },
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Ver clases agregadas', style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 8), // Separador vertical
            Image.asset(
              'assets/imagenes/imagenBoton2.png',
              width: 90,
              height: 90,
            ),
          ],
        ),
      ),
    );
  }
}
