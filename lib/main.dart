import 'package:asistent_asistencia/screens/screens.dart';
import 'package:asistent_asistencia/services/notifications_services.dart';
import 'package:asistent_asistencia/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:intl/date_symbol_data_local.dart';

/// Clave global para manejar la navegación desde cualquier parte de la app.
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

/// Función principal que inicializa la app.
///
/// - Inicializa bindings de Flutter para poder usar async antes de runApp.
/// - Configura el formateo de fechas en español.
/// - Inicializa el servicio de notificaciones.
/// - Inicializa zonas horarias.
/// - Inicia la app envolviendo en un ChangeNotifierProvider para el manejo del tema.
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializa localización para fechas en español
  await initializeDateFormatting('es', null);

  // Inicializa notificaciones (configuración y permisos)
  await Notifications.init();

  // Inicializa zonas horarias para manejo correcto de tiempos
  tz.initializeTimeZones();

  // Ejecuta la app con Provider para manejo de temas
  runApp(
    ChangeNotifierProvider(create: (_) => ThemeProvider(), child: MyApp()),
  );
}

/// Construye un MaterialApp que escucha cambios en ThemeProvider para
/// alternar entre tema claro y oscuro.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Obtiene el proveedor del tema para conocer si está en modo oscuro
    final themeProvider = Provider.of<ThemeProvider>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      navigatorKey: navigatorKey,
      title: 'App NovaAssitent',

      // Tema claro predeterminado
      theme: AppTheme.lightTheme,

      // Tema oscuro definido
      darkTheme: AppTheme.darkTheme,

      // Define si usa tema claro u oscuro basado en el provider
      themeMode: themeProvider.isDark ? ThemeMode.dark : ThemeMode.light,

      // Pantalla inicial de la app y esta navega a las demas
      home: LoginScreen(),
    );
  }
}
