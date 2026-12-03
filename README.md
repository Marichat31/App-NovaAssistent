# NovaAssistent

NovaAssistent es una aplicación móvil desarrollada con Flutter y Dart para ayudar a los estudiantes de la universidad NovaUniversitas a recordar el registro de su asistencia en la plataforma Kabl.

La aplicación permite configurar el horario de clases y envía automáticamente dos recordatorios:

- Uno 5 minutos antes del inicio de la clase.
- Uno al momento en que comienza la clase.

> Proyecto desarrollado para la materia de Ingeniería de Requisitos.

## Tecnologías utilizadas

- Dart
- Flutter
- Android Studio
- Sistema de notificaciones de Android

## Interfaz inicial

![Pantalla inicial de NovaAssistent](screenshots/screenshots/01-pantalla-inicial.png)

Al abrir la aplicación se muestra la interfaz principal, desde la cual el usuario puede acceder a las opciones disponibles y consultar o configurar sus clases.

## Configuración del horario

![Configuración del horario de clases](screenshots/screenshots/02-configuracion-horario.png)

En esta sección el usuario registra o selecciona sus materias y sus horarios. Estos datos se utilizan para determinar cuándo deben enviarse las notificaciones de asistencia.

## Recordatorios de asistencia

![Recordatorio de asistencia](screenshots/screenshots/03-recordatorio-asistencia.png)

Cuando se acerca una clase, la aplicación envía una notificación para recordar al estudiante que debe registrar su asistencia en la plataforma Kabl. Se envía otro recordatorio a la hora de inicio de la clase.

## Funcionamiento general

1. El usuario abre NovaAssistent.
2. Configura su horario y las materias correspondientes.
3. La aplicación guarda la información y programa las notificaciones.
4. Antes de cada clase, NovaAssistent envía un recordatorio.
5. A la hora de inicio también envía una segunda notificación.
6. El estudiante utiliza el recordatorio para ingresar a Kabl y registrar su asistencia.

## Requisitos previos

- Flutter instalado
- Android Studio instalado
- Un dispositivo Android o emulador configurado
- Permisos de notificación habilitados en el dispositivo

## Instalación y ejecución

1. Clona el repositorio:

   ```bash
   git clone https://github.com/Marichat31/App-NovaAssistent.git
   cd App-NovaAssistent
   ```

2. Instala las dependencias:

   ```bash
   flutter pub get
   ```

3. Conecta un dispositivo Android o inicia un emulador, y verifica que Flutter lo detecte:

   ```bash
   flutter devices
   ```

4. Ejecuta la aplicación:

   ```bash
   flutter run
   ```

5. Cuando la app lo solicite, acepta el permiso de notificaciones.

## Autora

**Maria Juarez Matias**
[LinkedIn](https://www.linkedin.com/in/maria-juárez-matías-744219426) · matiasmaria932004@gmail.com
