// Importa el paquete para crear barras de calificación con estrellas.
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:asistent_asistencia/screens/custom_app/custom_app_bar.dart';
import 'package:flutter/material.dart';

// Declara un widget con estado (StatefulWidget) llamado "Calificar".
class Calificar extends StatefulWidget {
  const Calificar({super.key});

  @override
  State<Calificar> createState() => _CalificarState();
}

class _CalificarState extends State<Calificar> {
  // Variable que almacena la calificación actual (inicia en 3).
  double _rating = 3;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Usa una AppBar personalizada con título y botón de retroceso.
      appBar: CustomAppBar(
        title: 'Califica la app', // Título mostrado en la barra superior.
        showBackButton: true, // Muestra el botón de "atrás".
        showActions: false, // No muestra íconos de acción.
      ),

      // Cuerpo de la pantalla centrado.
      body: Center(
        child: Padding(
          padding: EdgeInsets.only(bottom: 100),

          // Columna vertical que organiza el contenido.
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '¿Qué te ha parecido NovaAsistent?',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 80),
              Text('Ayúdanos a calificar la experiencia en el sistema'),
              SizedBox(height: 15),

              // Widget que permite al usuario seleccionar una calificación.
              RatingBar.builder(
                initialRating: _rating, // Valor inicial de la calificación.
                minRating: 1, // Valor mínimo permitido.
                direction: Axis.horizontal,
                allowHalfRating: true,
                itemCount: 5,
                itemPadding: EdgeInsets.symmetric(horizontal: 4.0),

                // Cómo se construyen las estrellas visualmente.
                itemBuilder:
                    (context, _) => Icon(Icons.star, color: Colors.amber),

                // Acción que se ejecuta al cambiar la calificación.
                onRatingUpdate: (rating) {
                  setState(() {
                    _rating = rating; // Se actualiza el valor mostrado.
                  });
                },
              ),

              SizedBox(height: 16),

              // Muestra la calificación actual seleccionada por el usuario.
              Text('Tu calificación: $_rating'),
            ],
          ),
        ),
      ),
    );
  }
}
