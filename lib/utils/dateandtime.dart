// Importaciones necesarias para manejo de base de datos, modelos, utilidades y widgets
import 'package:asistent_asistencia/database/db.dart';
import 'package:asistent_asistencia/models/reminder.dart';
import 'package:asistent_asistencia/utils/addreminder.dart';
import 'package:asistent_asistencia/widgets/listview.dart';
import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

/// Widget principal que permite seleccionar una fecha en un calendario,
/// agregar recordatorios para ese día, y mostrar la lista de recordatorios guardados.
class DateandTimePicker extends StatefulWidget {
  const DateandTimePicker({super.key});

  @override
  State<DateandTimePicker> createState() => _DateandTimePickerState();
}

class _DateandTimePickerState extends State<DateandTimePicker> {
  // Fecha actualmente enfocada en el calendario (por defecto el dia actual)
  DateTime _focusedDay = DateTime.now();

  // Fecha seleccionada por el usuario (inicialmente nula)
  DateTime? _selectedDay;

  // Lista local de recordatorios cargados desde la base de datos
  List<Reminder> reminders = [];
  final Map<DateTime, List<Reminder>> events = {};
  final TextEditingController _eventController = TextEditingController();
  @override
  void initState() {
    super.initState();
    // Al iniciar, cargar recordatorios guardados desde la base de datos
    _loadReminders();
  }

  @override
  void dispose() {
    _eventController.dispose();
    super.dispose();
  }

  // --- Funciones auxiliares ---

  /// Se ejecuta cuando el usuario selecciona un día en el calendario.
  /// Actualiza la fecha seleccionada y enfocada, y muestra un diálogo
  /// para agregar un nuevo recordatorio en esa fecha.
  void _handleDaySelected(DateTime selectedDay, DateTime focusedDay) {
    setState(() {
      _selectedDay = selectedDay;
      _focusedDay = focusedDay;
    });
    showAddEventDialog(
      context: context,
      controller: _eventController,
      selectedDate: selectedDay,
      onSave: (event) async {
        // Crear un nuevo recordatorio con la información ingresada
        final reminder = Reminder(
          recordatorio: event.title,
          fecha:
              DateTime(
                selectedDay.year,
                selectedDay.month,
                selectedDay.day,
              ).toIso8601String(),
        );

        await DBHelper.insertarRecordatorio(reminder);

        // Recargar la lista de recordatorios para actualizar la UI
        await _loadReminders();

        // Limpiar el controlador de texto
        _eventController.clear();
      },
    );
  }

  /// Carga la lista de recordatorios desde la base de datos y actualiza la UI.
  Future<void> _loadReminders() async {
    reminders = await DBHelper.obtenerRecordatorios();
    setState(() {});
  }

  /// Elimina un recordatorio dado y recarga la lista.
  /// Muestra un mensaje de confirmación tras la eliminación.
  Future<void> _eliminarYRecargar(Reminder reminder) async {
    await DBHelper.eliminarRecordatorio(reminder.id!);
    await _loadReminders(); // Recarga lista actualizada

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Recordatorio eliminado correctamente'),
        duration: Duration(seconds: 2),
        backgroundColor: Colors.green,
      ),
    );

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    DateTime today = DateTime.now();

    return Scaffold(
      body: Column(
        children: [
          Container(
            child: TableCalendar(
              locale: 'es',
              rowHeight: 35,
              headerStyle: HeaderStyle(
                formatButtonVisible: false,
                titleCentered: true,
              ),
              focusedDay: today,
              onDaySelected: _handleDaySelected,
              availableGestures: AvailableGestures.all,
              selectedDayPredicate: (day) => isSameDay(day, today),
              firstDay: DateTime.utc(2000, 01, 01),
              lastDay: DateTime.utc(2030, 01, 01),
            ),
          ),

          const SizedBox(height: 10),
          Expanded(
            child: ReminderList(
              reminders: reminders,
              onDelete: _eliminarYRecargar,
            ),
          ),
        ],
      ),
    );
  }
}
