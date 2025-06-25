import 'package:asistent_asistencia/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

/// Contenedor personalizado que contiene los controles de navegación para un PageView.
///
/// Muestra:
/// - Botón "SALTAR" que lleva directamente a la pantalla principal.
/// - Indicador de páginas con efecto 'Worm'.
/// - Botón que cambia de texto entre "NEXT" y "INICIAR" según la página actual,
///   y navega o avanza la página correspondiente.
class MyContainer extends StatelessWidget {
  const MyContainer({
    super.key,
    required this.controller,
    required this.currentPage,
  });

  final PageController controller;
  final int currentPage;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      height: 80,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextButton(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => SimpleAppBarPage()),
              );
            },
            child: const Text("SALTAR"),
          ),
          Center(
            child: SmoothPageIndicator(
              controller: controller,
              count: 3,
              effect: WormEffect(
                spacing: 16,
                dotColor: Colors.black26,
                activeDotColor: Colors.teal.shade700,
              ),
              onDotClicked:
                  (index) => controller.animateToPage(
                    index,
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.easeIn,
                  ),
            ),
          ),
          TextButton(
            onPressed: () {
              if (currentPage == 2) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => SimpleAppBarPage()),
                );
              } else {
                controller.nextPage(
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeInOut,
                );
              }
            },
            child: Text(currentPage == 2 ? 'INICIAR' : 'NEXT'),
          ),
        ],
      ),
    );
  }
}
