import 'package:flutter/foundation.dart';

import '../data/puzzles/daily_puzzle.dart';
import '../data/puzzles/puzzle_catalog.dart';
import '../data/storage/progress_store.dart';
import '../domain/answer_check.dart';
import '../domain/game_rules.dart';
import '../domain/models/player_progress.dart';
import '../domain/models/puzzle.dart';

class SolveResult {
  const SolveResult({
    required this.correct,
    required this.coinsAwarded,
    required this.alreadyCleared,
    required this.newAchievements,
  });

  const SolveResult.incorrect()
    : correct = false,
      coinsAwarded = 0,
      alreadyCleared = false,
      newAchievements = const <String>[];

  final bool correct;
  final int coinsAwarded;
  final bool alreadyCleared;
  final List<String> newAchievements;
}

class GameController extends ChangeNotifier {
  GameController({
    required ProgressStore store,
    required PlayerProgress progress,
    List<Puzzle>? campaign,
    DateTime Function()? clock,
  }) : _store = store,
       _progress = progress,
       _campaign = campaign ?? buildCampaign(),
       _clock = clock ?? DateTime.now;

  final ProgressStore _store;
  final List<Puzzle> _campaign;
  final DateTime Function() _clock;
  PlayerProgress _progress;

  PlayerProgress get progress => _progress;

  List<Puzzle> get campaign => _campaign;

  DateTime get now => _clock();

  Puzzle puzzleByLevel(int level) {
    return _campaign.firstWhere((puzzle) => puzzle.level == level);
  }

  List<Puzzle> puzzlesIn(PuzzleCategory? category) {
    if (category == null) return _campaign;
    return _campaign.where((puzzle) => puzzle.category == category).toList();
  }

  int clearedIn(PuzzleCategory category) {
    return puzzlesIn(category).where((puzzle) => _progress.isCleared(puzzle.level)).length;
  }

  Puzzle dailyPuzzle([DateTime? date]) => buildDailyPuzzle(date ?? now);

  bool dailyCompletedOn(DateTime date) => _progress.lastDaily == isoDate(date);

  bool get dailyCompletedToday => dailyCompletedOn(now);

  Future<bool> spendCoins(int amount) async {
    if (amount <= 0 || _progress.coins < amount) return false;
    _progress = _progress.copyWith(
      coins: _progress.coins - amount,
      hintsUsed: _progress.hintsUsed + 1,
    );
    await _store.save(_progress);
    notifyListeners();
    return true;
  }

  Future<SolveResult> submitCampaign({
    required Puzzle puzzle,
    required String rawAnswer,
    required bool usedHint,
  }) async {
    if (puzzle.level < 1) {
      throw ArgumentError.value(puzzle.level, 'level', 'Use the daily submit path.');
    }
    if (!isCorrectAnswer(puzzle, rawAnswer)) return const SolveResult.incorrect();
    if (_progress.isCleared(puzzle.level)) {
      return const SolveResult(
        correct: true,
        coinsAwarded: 0,
        alreadyCleared: true,
        newAchievements: <String>[],
      );
    }

    final reward = clearReward(puzzle.difficulty, usedHint: usedHint);
    final streak = usedHint ? 0 : _progress.noHintStreak + 1;
    var next = _progress.copyWith(
      coins: _progress.coins + reward,
      lifetimeCoins: _progress.lifetimeCoins + reward,
      clearedLevels: {..._progress.clearedLevels, puzzle.level},
      noHintStreak: streak,
      bestNoHintStreak: streak > _progress.bestNoHintStreak
          ? streak
          : _progress.bestNoHintStreak,
    );
    final fresh = _applyAchievements(next);
    next = fresh.progress;
    _progress = next;
    await _store.save(next);
    notifyListeners();
    return SolveResult(
      correct: true,
      coinsAwarded: reward,
      alreadyCleared: false,
      newAchievements: fresh.freshIds,
    );
  }

  Future<SolveResult> submitDaily({
    required Puzzle puzzle,
    required String rawAnswer,
    required bool usedHint,
  }) async {
    if (!isCorrectAnswer(puzzle, rawAnswer)) return const SolveResult.incorrect();
    final today = isoDate(now);
    if (_progress.lastDaily == today) {
      return const SolveResult(
        correct: true,
        coinsAwarded: 0,
        alreadyCleared: true,
        newAchievements: <String>[],
      );
    }

    final reward = dailyReward(usedHint: usedHint);
    final streak = isYesterday(_progress.lastDaily, now) ? _progress.dailyStreak + 1 : 1;
    var next = _progress.copyWith(
      coins: _progress.coins + reward,
      lifetimeCoins: _progress.lifetimeCoins + reward,
      lastDaily: today,
      dailyStreak: streak,
      dailiesCompleted: _progress.dailiesCompleted + 1,
    );
    final fresh = _applyAchievements(next);
    next = fresh.progress;
    _progress = next;
    await _store.save(next);
    notifyListeners();
    return SolveResult(
      correct: true,
      coinsAwarded: reward,
      alreadyCleared: false,
      newAchievements: fresh.freshIds,
    );
  }

  Future<void> setSound(bool enabled) async {
    _progress = _progress.copyWith(soundOn: enabled);
    await _store.save(_progress);
    notifyListeners();
  }

  Future<void> setHaptics(bool enabled) async {
    _progress = _progress.copyWith(hapticsOn: enabled);
    await _store.save(_progress);
    notifyListeners();
  }

  Future<void> resetProgress() async {
    _progress = PlayerProgress.initial().copyWith(
      soundOn: _progress.soundOn,
      hapticsOn: _progress.hapticsOn,
    );
    await _store.save(_progress);
    notifyListeners();
  }

  ({PlayerProgress progress, List<String> freshIds}) _applyAchievements(
    PlayerProgress next,
  ) {
    final earned = unlockedAchievementIds(progress: next, campaign: _campaign);
    final fresh = earned.difference(next.achievementIds).toList()..sort();
    return (
      progress: next.copyWith(achievementIds: {...next.achievementIds, ...earned}),
      freshIds: fresh,
    );
  }
}
