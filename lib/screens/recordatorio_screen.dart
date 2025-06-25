// Importaciones necesarias
import 'package:asistent_asistencia/screens/custom_app/custom_app_bar.dart';
import 'package:asistent_asistencia/utils/dateandtime.dart';
import 'package:asistent_asistencia/utils/utils.dart';
import 'package:flutter/material.dart';

class MyRecordatorioScreen extends StatefulWidget {
  const MyRecordatorioScreen({super.key});

  @override
  State<MyRecordatorioScreen> createState() => _MyRecordatorioScreenState();
}

/// Estado de la pantalla de recordatorios.
class _MyRecordatorioScreenState extends State<MyRecordatorioScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Barra superior personalizada
      appBar: CustomAppBar(
        title: 'Mis Recordatorios',
        showBackButton: true,
        showActions: false,
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'Recordatorios importantes',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ),

          // Componente personalizado que permite seleccionar fecha y hora
          Expanded(child: DateandTimePicker()),
        ],
      ),
    );
  }
}
