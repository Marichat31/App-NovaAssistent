import 'package:asistent_asistencia/screens/custom_app/funcionalidad/nuevaversion.dart/formulario.dart';
import 'package:asistent_asistencia/widgets/mi_sized.dart';
import 'package:flutter/material.dart';

/// Widget que muestra un mensaje informativo y dos botones para agregar clases
/// o ver las clases agregadas.
///
/// Contiene:
/// - Un texto central que explica la acción requerida.
/// - Un botón para agregar una clase, que abre un formulario.
/// - Un botón personalizado (MySized) para ver las clases agregadas.
class MyPrimerWid extends StatelessWidget {
  const MyPrimerWid({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Para agregar horario, necesitas agregar una clase',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 80),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SizedBox(
                  width: 150,
                  height: 200,
                  child: ElevatedButton(
                    onPressed: () async {
                      // Navega a la pantalla FormHorario y espera resultado
                      final result = await Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => FormHorario()),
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
                        const Text(
                          'Agregar clase',
                          style: TextStyle(fontSize: 16),
                        ),
                        const SizedBox(height: 12),
                        Image.asset(
                          'assets/imagenes/imagenBoton1.png',
                          width: 90,
                          height: 90,
                        ),
                      ],
                    ),
                  ),
                ),

                // Segundo botón personalizado que muestra las clases agregadas
                const MySized(),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
