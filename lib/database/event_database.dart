import 'package:mini_events_registration_app/modales/event_regesration_models.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBHelper {
  // Singleton pattern
  static final DBHelper instance = DBHelper._init();
  // Database instance
  static Database? _database;
  // Private constructor
  DBHelper._init();
  // Initialize the database
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('events.db');
    return _database!;
  }

  // Create the database schema

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
  CREATE TABLE events(
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  eventTitle TEXT NOT NULL,
  description TEXT NOT NULL,
  eventDate TEXT NOT NULL,
  eventTime TEXT NOT NULL,
  location TEXT NOT NULL,
  imagePath TEXT
)



''');
  }

  // Insert a new event into the database
  Future<int> insertEvent(Event event) async {
    final db = await instance.database;
    return await db.insert('events', event.toMap());
  }

  // Fetch all events from the database
  Future<List<Event>> fetachEvents() async {
    final db = await instance.database;
    final maps = await db.query('events', orderBy: 'eventDate DESC');
    return maps.map((map) => Event.fromMap(map)).toList();
  }

  // Close the database
  Future close() async {
    final db = await instance.database;
    db.close();
  }
}
