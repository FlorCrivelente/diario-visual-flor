import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/memory.dart';

class StorageService {
  static const String _storageKey = 'memories';

  // Salva todas as memórias
  static Future<void> saveMemories(List<Memory> memories) async {
    final prefs = await SharedPreferences.getInstance();

    final data = memories
        .map((memory) => memory.toMap())
        .toList();

    await prefs.setString(
      _storageKey,
      jsonEncode(data),
    );
  }

  // Carrega todas as memórias
  static Future<List<Memory>> loadMemories() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      final jsonString = prefs.getString(_storageKey);

      if (jsonString == null) {
        return [];
      }

      final List<dynamic> decoded =
          jsonDecode(jsonString);

      return decoded
          .map((item) => Memory.fromMap(item))
          .toList();
    } catch (e) {
      return [];
    }
  }

  // Remove uma memória pelo ID
  static Future<void> deleteMemory(String id) async {
    final memories = await loadMemories();

    memories.removeWhere(
      (memory) => memory.id == id,
    );

    await saveMemories(memories);
  }
}