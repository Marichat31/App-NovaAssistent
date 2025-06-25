// Importaciones necesarias
import 'package:asistent_asistencia/screens/confirmar_asistencia.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz; //manejo de zonas horarias
import 'package:asistent_asistencia/main.dart';

/// Clase estática para manejar todas las notificaciones locales de la aplicación
class Notifications {
  /// Instancia global del plugin para acceder a las funciones de notificaciones
  static final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  /// Función que se ejecuta cuando el usuario toca una notificación
  static Future<void> onDidReceiveNotificationResponse(
    NotificationResponse notificationResponse,
  ) async {
    final payload = notificationResponse.payload;

    // Verifica que el payload no sea nulo ni esté vacío
    if (payload != null && payload.isNotEmpty) {
      // Usa navigatorKey para navegar a la pantalla de confirmación con el payload como parámetro
      navigatorKey.currentState?.push(
        MaterialPageRoute(
          builder: (context) => ConfirmacionScreen(materia: payload),
        ),
      );
    }
  }

  /// Inicializa el sistema de notificaciones locales
  static Future<void> init() async {
    // Configuración para Android: define el ícono que se usará en las notificaciones
    const AndroidInitializationSettings androidInitializationSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    // Configuración básica para iOS
    const DarwinInitializationSettings iOSInitializationSettings =
        DarwinInitializationSettings();

    // Agrupa ambas configuraciones
    const InitializationSettings initializationSettings =
        InitializationSettings(
          android: androidInitializationSettings,
          iOS: iOSInitializationSettings,
        );

    // Inicializa el plugin con las configuraciones y los callbacks para manejar interacciones
    await flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse:
          onDidReceiveNotificationResponse, // callback al tocar una notificación
      onDidReceiveBackgroundNotificationResponse:
          onDidReceiveNotificationResponse, // callback si la app está en segundo plano
    );

    // Solicita permisos para notificaciones (necesario en Android 13+)
    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.requestNotificationsPermission();
  }

  /// Muestra una notificación inmediata
  ///
  /// titulo es el título de la notificación
  /// body es el contenido del mensaje
  static Future<void> mostrarNotificacion(String titulo, String body) async {
    // Configura los detalles de la notificación para Android e iOS
    const NotificationDetails platformChannelSpecifics = NotificationDetails(
      android: AndroidNotificationDetails(
        'channelId', // ID del canal de notificación
        'channelName', // Nombre del canal visible al usuario
        importance: Importance.high, // Nivel de importancia (alto)
        priority: Priority.high, // Prioridad alta para mostrar de inmediato
      ),
      iOS: DarwinNotificationDetails(), // Detalles por defecto para iOS
    );

    // Muestra la notificación
    await flutterLocalNotificationsPlugin.show(
      0,
      titulo,
      body,
      platformChannelSpecifics, // Configuración de la notificación
    );
  }

  /// Programa una notificación para una fecha y hora futura
  ///
  /// id es un identificador único para esta notificación programada
  /// titulo es el título del mensaje
  /// body es el contenido
  /// scheduleDate es la fecha y hora cuando debe mostrarse
  static Future<void> mostrarNotificacionSchedule({
    required int id,
    required String titulo,
    required String body,
    required DateTime scheduleDate,
    String? payload,
  }) async {
    // Detalles de la notificación para Android e iOS
    const NotificationDetails platformChannelSpecifics = NotificationDetails(
      android: AndroidNotificationDetails(
        'channelId', // ID del canal (debe coincidir con uno registrado)
        'Recordatorios de clase', // Nombre del canal
        importance: Importance.high,
        priority: Priority.high,
      ),
      iOS: DarwinNotificationDetails(),
    );

    // Programación de la notificación usando zona horaria local
    await flutterLocalNotificationsPlugin.zonedSchedule(
      id,
      titulo,
      body,
      _nextInstanceOfTime(scheduleDate),
      platformChannelSpecifics, // Configuración visual
      androidScheduleMode:
          AndroidScheduleMode
              .exactAllowWhileIdle, // Permite mostrar incluso en modo inactivo
      matchDateTimeComponents: DateTimeComponents.time,
      payload: payload, // Dato adicional
    );
  }

  static tz.TZDateTime _nextInstanceOfTime(DateTime time) {
    final now = tz.TZDateTime.now(tz.local);
    var scheduledDate = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      time.hour,
      time.minute,
    );

    if (scheduledDate.isBefore(now)) {
      scheduledDate = scheduledDate.add(Duration(days: 1));
    }

    return scheduledDate;
  }
}
