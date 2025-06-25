// Importaciones necesarias
import 'package:flutter/material.dart';
import 'package:asistent_asistencia/screens/custom_app/custom_app_bar.dart'; // AppBar personalizada
import 'package:asistent_asistencia/utils/question.dart'; // Lista de preguntas frecuentes
import 'package:asistent_asistencia/utils/card_preguntas.dart'; // Widget para mostrar cada pregunta

// Pantalla que muestra una lista de preguntas frecuentes con sus respuestas
class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Ayuda',
        showBackButton: true,
        showActions: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        // Lista que muestra todas las preguntas y respuestas
        child: ListView.builder(
          itemCount: preguntas.length, // Número de preguntas
          itemBuilder: (context, index) {
            final questions = preguntas[index];
            return CardPreguntas(
              question: questions['question']!, // Pregunta
              answer: questions['answer']!, // Respuesta
            );
          },
        ),
      ),
    );
  }
}
