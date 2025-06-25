// Importa un widget personalizado usado como contenedor en la parte inferior
import 'package:asistent_asistencia/widgets/my_container.dart';
import 'package:flutter/material.dart';

/// Pantalla de introducción (onboarding) que muestra información sobre las funcionalidades de la app.
///
/// Recibe el nombre del usuario como parámetro para personalizar el saludo.
class OnboardingScreen extends StatefulWidget {
  final String name;

  const OnboardingScreen({Key? key, required this.name}) : super(key: key);

  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

/// Estado de la pantalla de onboarding.
class _OnboardingScreenState extends State<OnboardingScreen> {
  /// Controlador para manejar el deslizamiento entre páginas.
  final PageController controller = PageController();

  /// Página actual en la que se encuentra el usuario.
  int currentPage = 0;

  /// Libera el recurso del controlador al salir.
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  /// Método que construye una página individual del onboarding.
  Widget buildPage({
    required Color color,
    required String title,
    required String subtitle,
    required String urlImage,
  }) {
    return Container(
      color: color,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 60),
          Text(
            title,
            style: const TextStyle(fontSize: 32, color: Colors.white),
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 24, color: Colors.white),
            ),
          ),
          Image.asset(urlImage, fit: BoxFit.cover, width: 200),
        ],
      ),
    );
  }

  /// Construye la UI principal del onboarding.
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: const EdgeInsets.only(bottom: 80),
        child: PageView(
          controller: controller,
          onPageChanged: (index) {
            setState(() {
              currentPage = index;
            });
          },
          children: [
            buildPage(
              color: Color(0xFF00a684),
              urlImage: 'assets/imagenes/imagen1.png',
              title: 'Hola ${widget.name}', // Saludo personalizado
              subtitle: '¡Puedes agregar tu horario de clases!',
            ),
            buildPage(
              color: Color(0xFF00a684),
              urlImage: 'assets/imagenes/reminder.png',
              title: '',
              subtitle: '¡Puedes guardar recordatorios importantes!',
            ),
            buildPage(
              color: Color(0xFF00a684),
              urlImage: 'assets/imagenes/imagen3.png',
              title: '',
              subtitle:
                  '¡También puedes revisar el historial de las asistencias tomadas y olvidadas!',
            ),
          ],
        ),
      ),

      // Widget inferior personalizado con botones de siguiente/finalizar
      bottomSheet: MyContainer(
        controller: controller,
        currentPage: currentPage,
      ),
    );
  }
}
