// importaciones necesarias
import 'package:asistent_asistencia/screens/custom_app/custom_app_bar.dart';
import 'package:asistent_asistencia/screens/custom_app/funcionalidad/nuevaversion.dart/mostrarClase.dart';
import 'package:asistent_asistencia/utils/editarClase.dart';
import 'package:flutter/material.dart';
import 'package:asistent_asistencia/models/modelo.dart';
import 'package:asistent_asistencia/database/db.dart';

/// Pantalla para mostrar y gestionar una lista de clases/horarios.
///
/// Esta clase muestra una lista de tarjetas (una por cada clase), donde el
/// usuario puede editar o eliminar cada una. Los datos provienen de la
/// pantalla anterior.
class ListaHorarios extends StatefulWidget {
  /// Lista de objetos Horario2 que representa cada clase
  final List<Horario2> horarios;

  /// Constructor que recibe los horarios
  const ListaHorarios({required this.horarios});

  @override
  State<ListaHorarios> createState() => _ListaHorariosState();
}

/// Estado interno de listaHorarios
/// Se encarga de manejar la lista local de clases, así como
/// la lógica para editar o eliminar elementos.
class _ListaHorariosState extends State<ListaHorarios> {
  // Lista de clases que se usa en pantalla
  late List<Horario2> _horarios;

  /// Inicializa el estado copiando la lista original recibida por el widget.
  @override
  void initState() {
    super.initState();
    _horarios = widget.horarios;
  }

  /// Elimina un horario de la base de datos y de la lista visible.
  Future<void> _eliminarHorario(BuildContext context, int id) async {
    // Elimina el horario en la base de datos
    await DBHelper.eliminarHorario(id);

    // Actualiza la interfaz quitando el horario de la lista local
    setState(() {
      _horarios.removeWhere((horario) => horario.id == id);
    });

    // Muestra un mensaje informativo
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Clase eliminada')));
  }

  /// Método principal que construye la interfaz de la pantalla.
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Usa la barra de navegación personalizada
      appBar: CustomAppBar(
        title: 'Ver horario',
        showBackButton: true,
        showActions: false,
      ),

      // Lista scrollable de tarjetas de clase
      body: ListView.builder(
        itemCount: _horarios.length,
        itemBuilder: (context, index) {
          final horario = _horarios[index];

          return Column(
            children: [
              // Agrega un espacio superior solo antes del primer item
              if (index == 0) SizedBox(height: 16),

              /// Widget reutilizable que muestra una clase en forma de tarjeta
              CardClase(
                horario: horario,
                index: index,

                // Función que se ejecuta al presionar "eliminar"
                onDelete: () => _eliminarHorario(context, horario.id!),

                // Función que se ejecuta al presionar "editar"
                onEdit: () async {
                  final horarioEditado = await editarHorarioDialog(
                    context,
                    horario,
                  );

                  // Si el usuario guardó cambios, se actualiza la lista
                  if (horarioEditado != null) {
                    setState(() {
                      _horarios[index] = horarioEditado;
                    });
                  }
                },
              ),
            ],
          );
        },
      ),
    );
  }
}
