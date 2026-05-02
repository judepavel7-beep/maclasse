import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart' as path_helper;
import 'package:crypto/crypto.dart';
import 'dart:convert';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('maclasse.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final fullPath = path_helper.join(dbPath, filePath);

    return await openDatabase(
      fullPath,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    // Table users
    await db.execute('''
      CREATE TABLE IF NOT EXISTS users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        username TEXT NOT NULL,
        email TEXT NOT NULL UNIQUE,
        password TEXT NOT NULL,
        created_at TEXT NOT NULL
      )
    ''');

    // Table etudiants
    await db.execute('''
      CREATE TABLE IF NOT EXISTS etudiants (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nom TEXT NOT NULL,
        prenom TEXT NOT NULL,
        telephone TEXT NOT NULL,
        email TEXT NOT NULL
      )
    ''');

    // Étudiants préenregistrés
    final List<Map<String, String>> etudiants = [
      {'nom': 'Bernard',  'prenom': 'Lucas',  'telephone': '+229 01 95 98 76', 'email': 'lucas.b@example.com'},
      {'nom': 'Moreau',   'prenom': 'Emma',   'telephone': '+229 01 40 11 22', 'email': 'emma.m@example.com'},
      {'nom': 'Petit',    'prenom': 'Julien', 'telephone': '+229 01 65 55 44', 'email': 'julien.p@example.com'},
      {'nom': 'Lefebvre', 'prenom': 'Chloé',  'telephone': '+229 01 31 88 99', 'email': 'chloe.l@example.com'},
      {'nom': 'Dubois',   'prenom': 'Thomas', 'telephone': '+229 01 48 99 00', 'email': 'thomas.d@example.com'},
      {'nom': 'Martin',   'prenom': 'Sophie', 'telephone': '+229 01 22 33 44', 'email': 'sophie.m@example.com'},
      {'nom': 'Dupont',   'prenom': 'Pierre', 'telephone': '+229 01 55 66 77', 'email': 'pierre.d@example.com'},
      {'nom': 'Leroy',    'prenom': 'Marie',  'telephone': '+229 01 88 99 00', 'email': 'marie.l@example.com'},
    ];

    for (final e in etudiants) {
      await db.insert('etudiants', e);
    }
  }

  // ── Hash mot de passe ─────────────────────────────────────────────────────
  String _hashPassword(String password) {
    final bytes = utf8.encode(password);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  // ── Inscription ───────────────────────────────────────────────────────────
  Future<String?> registerUser({
    required String username,
    required String email,
    required String password,
  }) async {
    // Retourne null si succès, sinon retourne le message d'erreur
    try {
      final db = await database;

      // Vérifier si email déjà utilisé
      final existing = await db.query(
        'users',
        where: 'email = ?',
        whereArgs: [email],
      );
      if (existing.isNotEmpty) {
        return 'Cet email est déjà utilisé.';
      }

      await db.insert('users', {
        'username': username,
        'email': email,
        'password': _hashPassword(password),
        'created_at': DateTime.now().toIso8601String(),
      });

      return null; // succès
    } catch (e) {
      return 'Erreur technique : $e';
    }
  }

  // ── Connexion ─────────────────────────────────────────────────────────────
  Future<Map<String, dynamic>?> loginUser({
    required String email,
    required String password,
  }) async {
    try {
      final db = await database;
      final result = await db.query(
        'users',
        where: 'email = ? AND password = ?',
        whereArgs: [email, _hashPassword(password)],
      );
      if (result.isNotEmpty) return result.first;
      return null;
    } catch (e) {
      return null;
    }
  }

  // ── Liste étudiants ───────────────────────────────────────────────────────
  Future<List<Map<String, dynamic>>> getAllEtudiants() async {
    try {
      final db = await database;
      return await db.query('etudiants', orderBy: 'nom ASC');
    } catch (e) {
      return [];
    }
  }

  Future<List<Map<String, dynamic>>> searchEtudiants(String query) async {
    try {
      final db = await database;
      return await db.query(
        'etudiants',
        where: 'nom LIKE ? OR prenom LIKE ?',
        whereArgs: ['%$query%', '%$query%'],
      );
    } catch (e) {
      return [];
    }
  }

  Future<void> insertEtudiant({
    required String nom,
    required String prenom,
    required String telephone,
    required String email,
  }) async {
    final db = await database;
    await db.insert('etudiants', {
      'nom': nom,
      'prenom': prenom,
      'telephone': telephone,
      'email': email,
    });
  }
}