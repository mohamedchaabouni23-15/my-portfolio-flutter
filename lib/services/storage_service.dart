import 'dart:convert'; // jsonEncode / jsonDecode
import 'package:flutter/services.dart'; // rootBundle (lire un asset)
import 'package:shared_preferences/shared_preferences.dart';
import '../models/student.dart';

/// Service = la partie qui lit et sauvegarde les données.
/// Les pages ne parlent jamais directement à SharedPreferences.
class StorageService {
  final SharedPreferencesAsync _prefs = SharedPreferencesAsync();

  // Le nom de la clé sous laquelle on range nos données.
  static const String _key = 'students';

  /// Charge les deux étudiants.
  Future<List<Student>> loadStudents() async {
    // 1. Essayer de lire la sauvegarde.
    String? jsonText = await _prefs.getString(_key);

    // 2. Premier lancement : rien de sauvegardé, on lit le JSON de départ.
    //    ??= : affecte seulement si jsonText est null.
    jsonText ??= await rootBundle.loadString('assets/data/portfolios.json');

    // 3. Texte JSON -> List de Map -> List<Student>.
    final List data = jsonDecode(jsonText);
    return data.map((s) => Student.fromJson(s)).toList();
  }

  /// Sauvegarde (après chaque ajout, modification ou suppression).
  Future<void> saveStudents(List<Student> students) async {
    // List<Student> -> List de Map -> texte JSON.
    final data = students.map((s) => s.toJson()).toList();
    await _prefs.setString(_key, jsonEncode(data));
  }

  /// Efface la sauvegarde : on repartira du JSON de départ.
  Future<void> reset() async {
    await _prefs.remove(_key);
  }
}
