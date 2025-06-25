import 'package:asistent_asistencia/models/asistencia.dart';
import 'package:asistent_asistencia/models/modelo.dart';
import 'package:asistent_asistencia/models/reminder.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

/// Clase encargada de gestionar toda la interacción con la base de datos local SQLite.
class DBHelper {
  static Database? _db;

  /// Devuelve una instancia de la base de datos, inicializándola si es necesario.
  static Future<Database> getDB() async {
    if (_db != null) return _db!;
    _db = await initDB();
    return _db!;
  }

  /// Inicializa la base de datos y crea las tablas necesarias si no existen.
  static Future<Database> initDB() async {
    final path = join(await getDatabasesPath(), 'horarios.db');

    return await openDatabase(
      path,
      version: 4,
      onCreate: (db, version) async {
        // Tabla de horarios o clases
        await db.execute('''
          CREATE TABLE horarios (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            materia TEXT,
            dia TEXT,
            hora_inicio TEXT,
            hora_fin TEXT
          )
        ''');

        // Tabla de asistencias relacionadas a un horario
        await db.execute('''
          CREATE TABLE asistencias (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            id_horario INTEGER,
            fecha TEXT,
            estado TEXT
          )
        ''');

        // Tabla de recordatorios personalizados
        await db.execute('''
          CREATE TABLE recordatorios (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            recordatorio TEXT,
            fecha TEXT
          )
        ''');
      },
    );
  }

  //  HORARIOS

  /// Inserta un nuevo horario/clase en la base de datos.
  /// Retorna el ID generado automáticamente.
  static Future<int> insertarHorario(Horario2 horario) async {
    final db = await getDB();
    return await db.insert('horarios', horario.toMap());
  }

  /// Obtiene todos los horarios registrados en la base de datos.
  static Future<List<Horario2>> obtenerHorarios() async {
    final db = await getDB();
    final List<Map<String, dynamic>> mapas = await db.query('horarios');
    return List.generate(mapas.length, (i) => Horario2.fromMap(mapas[i]));
  }

  /// Elimina **todos** los horarios registrados.
  static Future<void> eliminarTodos() async {
    final db = await getDB();
    await db.delete('horarios');
  }

  /// Elimina un horario específico por su ID.
  static Future<void> eliminarHorario(int id) async {
    final db = await getDB();
    await db.delete('horarios', where: 'id = ?', whereArgs: [id]);
  }

  /// Actualiza los datos de un horario existente en base a su ID.
  static Future<void> actualizarHorario(Horario2 horario) async {
    final db = await getDB();
    await db.update(
      'horarios',
      horario.toMap(),
      where: 'id = ?',
      whereArgs: [horario.id],
    );
  }

  //  ASISTENCIAS

  /// Inserta un registro de asistencia asociado a un horario.
  static Future<int> insertarAsistencia(Asistencia asistencia) async {
    final db = await getDB();
    return await db.insert('asistencias', asistencia.toMap());
  }

  /// Devuelve todas las asistencias registradas.
  static Future<List<Asistencia>> obtenerAsistencias() async {
    final db = await getDB();
    final List<Map<String, dynamic>> mapas = await db.query('asistencias');
    return List.generate(mapas.length, (i) => Asistencia.fromMap(mapas[i]));
  }

  /// Elimina una asistencia específica por su ID.
  static Future<void> eliminarAsistencia(int id) async {
    final db = await getDB();
    await db.delete('asistencias', where: 'id = ?', whereArgs: [id]);
  }

  // RECORDATORIOS

  /// Inserta un nuevo recordatorio personalizado.
  static Future<int> insertarRecordatorio(Reminder reminder) async {
    final db = await getDB();
    return await db.insert('recordatorios', reminder.toMap());
  }

  /// Obtiene todos los recordatorios registrados.
  static Future<List<Reminder>> obtenerRecordatorios() async {
    final db = await getDB();
    final List<Map<String, dynamic>> mapas = await db.query('recordatorios');
    return List.generate(mapas.length, (i) => Reminder.fromMap(mapas[i]));
  }

  /// Elimina un recordatorio por su ID.
  static Future<void> eliminarRecordatorio(int id) async {
    final db = await getDB();
    await db.delete('recordatorios', where: 'id = ?', whereArgs: [id]);
  }

  /// Actualiza un recordatorio existente por su ID.
  static Future<void> actualizarRecordatorio(Reminder reminder) async {
    final db = await getDB();
    await db.update(
      'recordatorios',
      reminder.toMap(),
      where: 'id = ?',
      whereArgs: [reminder.id],
    );
  }
}
