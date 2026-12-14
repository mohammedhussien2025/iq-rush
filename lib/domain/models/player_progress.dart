class PlayerProgress {
  const PlayerProgress({
    required this.coins,
    required this.lifetimeCoins,
    required this.clearedLevels,
    required this.achievementIds,
    required this.soundOn,
    required this.hapticsOn,
    required this.noHintStreak,
    required this.bestNoHintStreak,
    required this.hintsUsed,
    required this.lastDaily,
    required this.dailyStreak,
    required this.dailiesCompleted,
  });

  factory PlayerProgress.initial() {
    return const PlayerProgress(
      coins: 40,
      lifetimeCoins: 0,
      clearedLevels: <int>{},
      achievementIds: <String>{},
      soundOn: true,
      hapticsOn: true,
      noHintStreak: 0,
      bestNoHintStreak: 0,
      hintsUsed: 0,
      lastDaily: null,
      dailyStreak: 0,
      dailiesCompleted: 0,
    );
  }

  final int coins;
  final int lifetimeCoins;
  final Set<int> clearedLevels;
  final Set<String> achievementIds;
  final bool soundOn;
  final bool hapticsOn;
  final int noHintStreak;
  final int bestNoHintStreak;
  final int hintsUsed;
  final String? lastDaily;
  final int dailyStreak;
  final int dailiesCompleted;

  static const campaignSize = 100;

  bool isCleared(int level) => clearedLevels.contains(level);

  bool isUnlocked(int level) {
    if (level < 1 || level > campaignSize) return false;
    return level == 1 || clearedLevels.contains(level - 1);
  }

  int get nextLevel {
    var level = 1;
    while (level <= campaignSize && clearedLevels.contains(level)) {
      level++;
    }
    return level > campaignSize ? campaignSize : level;
  }

  bool get campaignComplete => clearedLevels.length >= campaignSize;

  PlayerProgress copyWith({
    int? coins,
    int? lifetimeCoins,
    Set<int>? clearedLevels,
    Set<String>? achievementIds,
    bool? soundOn,
    bool? hapticsOn,
    int? noHintStreak,
    int? bestNoHintStreak,
    int? hintsUsed,
    Object? lastDaily = _unset,
    int? dailyStreak,
    int? dailiesCompleted,
  }) {
    return PlayerProgress(
      coins: coins ?? this.coins,
      lifetimeCoins: lifetimeCoins ?? this.lifetimeCoins,
      clearedLevels: clearedLevels ?? this.clearedLevels,
      achievementIds: achievementIds ?? this.achievementIds,
      soundOn: soundOn ?? this.soundOn,
      hapticsOn: hapticsOn ?? this.hapticsOn,
      noHintStreak: noHintStreak ?? this.noHintStreak,
      bestNoHintStreak: bestNoHintStreak ?? this.bestNoHintStreak,
      hintsUsed: hintsUsed ?? this.hintsUsed,
      lastDaily: lastDaily == _unset ? this.lastDaily : lastDaily as String?,
      dailyStreak: dailyStreak ?? this.dailyStreak,
      dailiesCompleted: dailiesCompleted ?? this.dailiesCompleted,
    );
  }

  Map<String, Object?> toJson() {
    final cleared = clearedLevels.toList()..sort();
    final achievements = achievementIds.toList()..sort();
    return {
      'v': 1,
      'coins': coins,
      'lifetimeCoins': lifetimeCoins,
      'clearedLevels': cleared,
      'achievementIds': achievements,
      'soundOn': soundOn,
      'hapticsOn': hapticsOn,
      'noHintStreak': noHintStreak,
      'bestNoHintStreak': bestNoHintStreak,
      'hintsUsed': hintsUsed,
      'lastDaily': lastDaily,
      'dailyStreak': dailyStreak,
      'dailiesCompleted': dailiesCompleted,
    };
  }

  factory PlayerProgress.fromJson(Map<String, Object?> json) {
    return PlayerProgress(
      coins: _asInt(json['coins'], 40),
      lifetimeCoins: _asInt(json['lifetimeCoins'], 0),
      clearedLevels: _intSet(json['clearedLevels']),
      achievementIds: _stringSet(json['achievementIds']),
      soundOn: json['soundOn'] as bool? ?? true,
      hapticsOn: json['hapticsOn'] as bool? ?? true,
      noHintStreak: _asInt(json['noHintStreak'], 0),
      bestNoHintStreak: _asInt(json['bestNoHintStreak'], 0),
      hintsUsed: _asInt(json['hintsUsed'], 0),
      lastDaily: json['lastDaily'] as String?,
      dailyStreak: _asInt(json['dailyStreak'], 0),
      dailiesCompleted: _asInt(json['dailiesCompleted'], 0),
    );
  }
}

const Object _unset = Object();

int _asInt(Object? value, int fallback) {
  if (value is int) return value;
  if (value is num) return value.round();
  return fallback;
}

Set<int> _intSet(Object? value) {
  if (value is! List) return <int>{};
  return value.whereType<num>().map((item) => item.round()).toSet();
}

Set<String> _stringSet(Object? value) {
  if (value is! List) return <String>{};
  return value.whereType<String>().toSet();
}
