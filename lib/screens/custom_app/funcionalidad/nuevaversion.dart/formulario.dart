import 'package:asistent_asistencia/controllers/horario_controller.dart';
import 'package:asistent_asistencia/screens/custom_app/custom_app_bar.dart';
import 'package:asistent_asistencia/screens/mostrar_horario.dart';
import 'package:flutter/material.dart';
import 'package:asistent_asistencia/database/db.dart';
import 'package:asistent_asistencia/models/modelo.dart';

/// Pantalla con formulario para agregar una clase al horario.
///
/// Permite al usuario ingresar la materia, día, hora de inicio y hora de fin.
/// También valida los datos, guarda el horario en la base de datos local
/// y redirige a la pantalla de lista de horarios.
class FormHorario extends StatefulWidget {
  const FormHorario({super.key});

  @override
  _FormHorarioState createState() => _FormHorarioState();
}

class _FormHorarioState extends State<FormHorario> {
  /// Clave global para validar y guardar el formulario
  final _formKey = GlobalKey<FormState>();

  /// Campos del formulario
  String? _materia;
  String? _diaSeleccionado;
  TimeOfDay _horaInicio = TimeOfDay.now();
  TimeOfDay _horaFin = TimeOfDay.now();

  /// Lista de días disponibles en el formulario
  final List<String> _dias = [
    'Lunes',
    'Martes',
    'Miércoles',
    'Jueves',
    'Viernes',
    'Sábado',
    'Domingo',
  ];

  /// Guarda el horario después de validar los datos del formulario
  void _guardarHorario() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      // Validar que la hora de fin sea posterior a la de inicio
      if (_horaFin.hour < _horaInicio.hour ||
          (_horaFin.hour == _horaInicio.hour &&
              _horaFin.minute <= _horaInicio.minute)) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'La hora de fin debe ser después de la hora de inicio',
            ),
          ),
        );
        return;
      }

      // Obtener la hora actual y programar notificaciones antes de la clase
      final now = DateTime.now();
      final horaInicioDateTime = DateTime(
        now.year,
        now.month,
        now.day,
        _horaInicio.hour,
        _horaInicio.minute,
      );
      final horaNotificacion = horaInicioDateTime.subtract(
        const Duration(minutes: 5),
      );
      final hora2Notificacion = horaInicioDateTime.subtract(
        const Duration(minutes: 50),
      );

      // Crear objeto Horario2 y guardarlo en la base de datos
      final nuevoHorario = Horario2(
        materia: _materia!,
        dia: _diaSeleccionado!,
        horaInicio: _horaInicio,
        horaFin: _horaFin,
      );

      await guardarHorario(
        nuevoHorario: nuevoHorario,
        horaNotificacion: horaNotificacion,
        horaInicioDateTime: horaInicioDateTime,
        materia: _materia!,
        // horaNotificacion2: hora2Notificacion, // Pendiente
      );

      // Obtener lista actualizada de horarios y navegar a la pantalla de lista
      final lista = await DBHelper.obtenerHorarios();
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => ListaHorarios(horarios: lista)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Agregar clase',
        showBackButton: true,
        showActions: false,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                /// Campo de texto para ingresar la materia
                TextFormField(
                  decoration: InputDecoration(
                    labelText: 'Materia',
                    icon: Icon(Icons.subject),
                  ),
                  validator:
                      (value) =>
                          value == null || value.isEmpty
                              ? 'Ingrese la materia'
                              : null,
                  onSaved: (value) => _materia = value,
                ),
                SizedBox(height: 20),

                /// Dropdown para seleccionar el día
                DropdownButtonFormField<String>(
                  decoration: InputDecoration(
                    labelText: 'Día',
                    icon: Icon(Icons.edit_calendar_sharp),
                  ),
                  value: _diaSeleccionado,
                  items:
                      _dias
                          .map(
                            (dia) =>
                                DropdownMenuItem(value: dia, child: Text(dia)),
                          )
                          .toList(),
                  onChanged:
                      (value) => setState(() => _diaSeleccionado = value),
                  validator:
                      (value) => value == null ? 'Seleccione un día' : null,
                ),
                SizedBox(height: 20),

                /// Selector de hora de inicio
                Row(
                  children: [
                    Icon(Icons.access_time),
                    SizedBox(width: 15),
                    Text('Hora de Inicio: '),
                    TextButton(
                      onPressed: () async {
                        final picked = await showTimePicker(
                          context: context,
                          initialTime: _horaInicio,
                        );
                        if (picked != null)
                          setState(() => _horaInicio = picked);
                      },
                      child: Text(_horaInicio.format(context)),
                    ),
                  ],
                ),
                SizedBox(height: 20),

                /// Selector de hora de fin
                Row(
                  children: [
                    Icon(Icons.access_time_filled),
                    SizedBox(width: 15),
                    Text('Hora de Fin: '),
                    TextButton(
                      onPressed: () async {
                        final picked = await showTimePicker(
                          context: context,
                          initialTime: _horaFin,
                        );
                        if (picked != null) setState(() => _horaFin = picked);
                      },
                      child: Text(_horaFin.format(context)),
                    ),
                  ],
                ),
                SizedBox(height: 50),

                /// Botón para agregar clase
                ElevatedButton(
                  onPressed: _guardarHorario,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color.fromARGB(255, 9, 199, 161),
                    foregroundColor: Colors.white,
                  ),
                  child: Text('Agregar Clase'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
