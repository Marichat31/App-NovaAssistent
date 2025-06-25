// Archivo de Card para mostrar preguntas frecuentes que pueden ayudar al usuario
import 'package:flutter/material.dart';

/// Widget personalizado que muestra una pregunta y su respuesta
/// dentro de una tarjeta expandible.
///
/// Utiliza un ExpansionTile para que la respuesta se muestre
/// solo cuando el usuario expanda la tarjeta.
///
class CardPreguntas extends StatelessWidget {
  /// Texto de la pregunta
  final String question;

  /// Texto de la respuesta
  final String answer;

  /// Constructor de la clase `CardPreguntas`
  const CardPreguntas({
    super.key,
    required this.question,
    required this.answer,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ExpansionTile(
        title: Text(
          question,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        children: [
          Padding(padding: const EdgeInsets.all(16.0), child: Text(answer)),
        ],
      ),
    );
  }
}
