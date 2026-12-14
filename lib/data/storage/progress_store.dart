import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/models/player_progress.dart';

abstract class ProgressStore {
  Future<PlayerProgress> load();

  Future<void> save(PlayerProgress progress);
}

class SharedPrefsProgressStore implements ProgressStore {
  static const storageKey = 'mind_quest_progress_v1';

  @override
  Future<PlayerProgress> load() async {
    final preferences = await SharedPreferences.getInstance();
    final raw = preferences.getString(storageKey);
    if (raw == null || raw.isEmpty) return PlayerProgress.initial();
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map) return PlayerProgress.initial();
      return PlayerProgress.fromJson(decoded.cast<String, Object?>());
    } on FormatException {
      return PlayerProgress.initial();
    } on TypeError {
      return PlayerProgress.initial();
    }
  }

  @override
  Future<void> save(PlayerProgress progress) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(storageKey, jsonEncode(progress.toJson()));
  }
}

class MemoryProgressStore implements ProgressStore {
  MemoryProgressStore([PlayerProgress? initial])
    : value = initial ?? PlayerProgress.initial();

  PlayerProgress value;

  @override
  Future<PlayerProgress> load() async => value;

  @override
  Future<void> save(PlayerProgress progress) async {
    value = progress;
  }
}
