import 'models/achievement.dart';
import 'models/player_progress.dart';
import 'models/puzzle.dart';

int clearReward(int difficulty, {required bool usedHint}) {
  final focusBonus = usedHint ? 0 : 6;
  return 8 + difficulty * 4 + focusBonus;
}

int dailyReward({required bool usedHint}) => usedHint ? 20 : 36;

int clueCost(int difficulty) => 10 + difficulty * 3;

int nudgeCost(int difficulty) => 18 + difficulty * 4;

String isoDate(DateTime date) {
  final local = DateTime(date.year, date.month, date.day);
  final month = local.month.toString().padLeft(2, '0');
  final day = local.day.toString().padLeft(2, '0');
  return '${local.year}-$month-$day';
}

String formatLongDate(DateTime date) {
  const months = <String>[
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];
  return '${months[date.month - 1]} ${date.day}, ${date.year}';
}

bool isYesterday(String? lastDaily, DateTime now) {
  if (lastDaily == null) return false;
  final yesterday = DateTime(now.year, now.month, now.day).subtract(
    const Duration(days: 1),
  );
  return lastDaily == isoDate(yesterday);
}

Set<String> unlockedAchievementIds({
  required PlayerProgress progress,
  required List<Puzzle> campaign,
}) {
  bool clearedAll(PuzzleCategory category) {
    final levels = campaign.where((puzzle) => puzzle.category == category);
    if (levels.isEmpty) return false;
    return levels.every((puzzle) => progress.clearedLevels.contains(puzzle.level));
  }

  final earned = <String>{};
  final cleared = progress.clearedLevels.length;
  if (cleared >= 1) earned.add('first_spark');
  if (cleared >= 10) earned.add('pathfinder');
  if (cleared >= 25) earned.add('analyst');
  if (cleared >= 50) earned.add('strategist');
  if (cleared >= PlayerProgress.campaignSize) earned.add('mind_master');
  if (progress.lifetimeCoins >= 100) earned.add('coin_cache');
  if (progress.lifetimeCoins >= 500) earned.add('treasury');
  if (progress.bestNoHintStreak >= 5) earned.add('focused');
  if (progress.dailiesCompleted >= 1) earned.add('daily_spark');
  if (progress.dailyStreak >= 7) earned.add('week_streak');
  if (clearedAll(PuzzleCategory.logic)) earned.add('logic_seal');
  if (clearedAll(PuzzleCategory.number)) earned.add('number_seal');
  if (clearedAll(PuzzleCategory.pattern)) earned.add('pattern_seal');
  if (clearedAll(PuzzleCategory.memory)) earned.add('memory_seal');
  if (clearedAll(PuzzleCategory.word)) earned.add('word_seal');
  if (clearedAll(PuzzleCategory.visual)) earned.add('visual_seal');
  return earned;
}

AchievementDef achievementById(String id) {
  return achievementCatalog.firstWhere((item) => item.id == id);
}
