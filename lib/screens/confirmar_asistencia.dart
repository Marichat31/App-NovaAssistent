// Importaciones necesarias
import 'package:asistent_asistencia/database/db.dart'; // Base de datos local
import 'package:asistent_asistencia/models/asistencia.dart'; // Modelo de asistencia
import 'package:asistent_asistencia/screens/custom_app/custom_app_bar.dart'; // AppBar personalizada
import 'package:flutter/material.dart'; // Widgets de Flutter
import 'package:intl/intl.dart'; // Formateo de fecha y hora

// Pantalla que permite confirmar la asistencia a una materia
class ConfirmacionScreen extends StatefulWidget {
  final String materia;

  const ConfirmacionScreen({Key? key, required this.materia}) : super(key: key);

  @override
  State<ConfirmacionScreen> createState() => _ConfirmacionScreenState();
}

class _ConfirmacionScreenState extends State<ConfirmacionScreen> {
  bool _asistenciaRegistrada = false; // Indica si el usuario ya confirmó

  // Fecha y hora actual formateada
  final String fechaFormateada = DateFormat(
    'dd/MM/yyyy HH:mm',
  ).format(DateTime.now());

  // Instancia de asistencia con estado "Tomada" (confirmada)
  late final Asistencia nuevaAsistencia = Asistencia(
    idHorario: 1,
    fecha: fechaFormateada,
    estado: 'Tomada',
  );

  @override
  void initState() {
    super.initState();

    // Espera 10 segundos para registrar la asistencia como "Olvidada" si no se confirma
    Future.delayed(Duration(seconds: 10), () async {
      if (!_asistenciaRegistrada && mounted) {
        print('Pasaron 10 segundos y no confirmó');

        final asistencia = Asistencia(
          idHorario: 1,
          fecha: DateFormat('dd/MM/yyyy HH:mm').format(DateTime.now()),
          estado: 'Olvidada',
        );

        await DBHelper.insertarAsistencia(asistencia); // Guarda como "Olvidada"
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Confirmar asistencia',
        showBackButton: true,
        showActions: false,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Mensaje con el nombre de la materia
            Text(
              '¿Confirmas tu asistencia a ${widget.materia}?',
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 24),

            // Botón para confirmar la asistencia
            ElevatedButton(
              child: Text('Confirmar'),
              onPressed: () async {
                await DBHelper.insertarAsistencia(
                  nuevaAsistencia,
                ); // Guarda como "Tomada"
                _asistenciaRegistrada = true; // Marca como registrada

                // Notifica al usuario
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Asistencia confirmada y guardada')),
                );

                Navigator.pop(context); // Cierra la pantalla
              },
            ),
          ],
        ),
      ),
    );
  }
}
