// Importaciones necesarias
import 'package:asistent_asistencia/database/db.dart'; // Base de datos local
import 'package:asistent_asistencia/models/asistencia.dart'; // Modelo de Asistencia
import 'package:asistent_asistencia/screens/custom_app/custom_app_bar.dart'; // AppBar personalizada
import 'package:flutter/material.dart';

// Pantalla que muestra un historial de asistencias registradas
class HistorialScreen extends StatefulWidget {
  const HistorialScreen({Key? key}) : super(key: key);

  @override
  _HistorialScreenState createState() => _HistorialScreenState();
}

class _HistorialScreenState extends State<HistorialScreen> {
  // Lista que almacena las asistencias obtenidas desde la base de datos
  List<Asistencia> listaAsistencias = [];

  @override
  void initState() {
    super.initState();
    cargarAsistencias(); // Carga las asistencias al iniciar
  }

  // Obtiene las asistencias desde la base de datos y actualiza el estado
  void cargarAsistencias() async {
    final asistencias = await DBHelper.obtenerAsistencias();
    setState(() {
      listaAsistencias = asistencias;
    });
  }

  // Elimina una asistencia por su ID y recarga la lista
  Future<void> eliminarAsistencia(int id) async {
    await DBHelper.eliminarAsistencia(id);
    cargarAsistencias();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Historial de asistencias',
        showBackButton: true,
        showActions: false,
      ),
      body:
          listaAsistencias.isEmpty
              ? Center(
                child: Text(
                  'No hay asistencias',
                  style: TextStyle(fontSize: 26, color: Colors.grey),
                ),
              )
              : ListView.builder(
                itemCount: listaAsistencias.length,
                itemBuilder: (context, index) {
                  final asistencia = listaAsistencias[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 15,
                    ),
                    child: ListTile(
                      // Icono representando el estado de la asistencia
                      // Si es 'tomada', se muestra un ícono verde de check.
                      // Si es 'olvidada', se muestra un ícono rojo de cancelación
                      leading: Icon(
                        asistencia.estado.toLowerCase() == 'tomada'
                            ? Icons.check_circle
                            : asistencia.estado.toLowerCase() == 'olvidada'
                            ? Icons.cancel
                            : Icons.access_time,
                        color:
                            asistencia.estado.toLowerCase() == 'tomada'
                                ? Colors.green
                                : asistencia.estado.toLowerCase() == 'olvidada'
                                ? Colors.red
                                : Colors.orange,
                      ),
                      title: Text('Fecha: ${asistencia.fecha}'),
                      subtitle: Text('Estado: ${asistencia.estado}'),
                      // Botón para eliminar una asistencia con confirmación
                      trailing: IconButton(
                        icon: Icon(Icons.delete, color: Colors.red),
                        onPressed: () async {
                          final confirmar = await showDialog<bool>(
                            context: context,
                            builder:
                                (context) => AlertDialog(
                                  title: Text('Confirmar eliminación'),
                                  content: Text(
                                    '¿Seguro que quieres eliminar esta asistencia?',
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed:
                                          () => Navigator.pop(context, false),
                                      child: Text('Cancelar'),
                                    ),
                                    TextButton(
                                      onPressed:
                                          () => Navigator.pop(context, true),
                                      child: Text('Eliminar'),
                                    ),
                                  ],
                                ),
                          );

                          if (confirmar == true) {
                            await eliminarAsistencia(asistencia.id!);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Asistencia eliminada')),
                            );
                          }
                        },
                      ),
                    ),
                  );
                },
              ),
    );
  }
}
