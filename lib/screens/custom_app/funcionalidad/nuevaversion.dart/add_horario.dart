import 'package:asistent_asistencia/screens/custom_app/custom_app_bar.dart';
import 'package:asistent_asistencia/widgets/primer_widget.dart';
import 'package:flutter/material.dart';

/// Pantalla AddHorario2 que permite al usuario agregar un nuevo horario.
///
/// Esta pantalla utiliza una `CustomAppBar` personalizada y
/// un widget llamado `MyPrimerWid` que contiene el formulario
///
/// Esta clase es un StatefulWidget porque puede cambiar dinámicamente su estado,
/// por ejemplo cuando se completa un formulario o se muestra un mensaje.
class AddHorario2 extends StatefulWidget {
  @override
  _AddHorario2State createState() => _AddHorario2State();
}

/// Estado asociado a la pantalla AddHorario2.
///
/// Encargado de construir el diseño visual utilizando `Scaffold` con una
/// app bar personalizada y un cuerpo que contiene el widget principal de contenido.
class _AddHorario2State extends State<AddHorario2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Barra de navegación personalizada
      appBar: CustomAppBar(
        title: 'Agregar Horario',
        showBackButton: true,
        showActions: false,
      ),
      // Cuerpo de la pantalla definido en otro widget reutilizable
      body: MyPrimerWid(),
    );
  }
}
