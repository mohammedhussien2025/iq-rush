class AchievementDef {
  const AchievementDef(this.id, this.title, this.detail);

  final String id;
  final String title;
  final String detail;
}

const achievementCatalog = <AchievementDef>[
  AchievementDef('first_spark', 'First Spark', 'Clear your first puzzle.'),
  AchievementDef('pathfinder', 'Pathfinder', 'Clear 10 campaign puzzles.'),
  AchievementDef('analyst', 'Analyst', 'Clear 25 campaign puzzles.'),
  AchievementDef('strategist', 'Strategist', 'Clear 50 campaign puzzles.'),
  AchievementDef('mind_master', 'Mind Master', 'Clear all 100 campaign puzzles.'),
  AchievementDef('coin_cache', 'Coin Cache', 'Earn 100 coins from puzzles.'),
  AchievementDef('treasury', 'Treasury', 'Earn 500 coins from puzzles.'),
  AchievementDef(
    'focused',
    'Focused Mind',
    'Clear 5 puzzles in a row without using a hint.',
  ),
  AchievementDef('daily_spark', 'Daily Spark', 'Complete a daily challenge.'),
  AchievementDef(
    'week_streak',
    'Seven-Day Streak',
    'Complete the daily challenge 7 days in a row.',
  ),
  AchievementDef('logic_seal', 'Logic Seal', 'Clear every logic puzzle.'),
  AchievementDef('number_seal', 'Number Seal', 'Clear every number puzzle.'),
  AchievementDef('pattern_seal', 'Pattern Seal', 'Clear every pattern puzzle.'),
  AchievementDef('memory_seal', 'Memory Seal', 'Clear every memory puzzle.'),
  AchievementDef('word_seal', 'Word Seal', 'Clear every word puzzle.'),
  AchievementDef('visual_seal', 'Visual Seal', 'Clear every visual puzzle.'),
];
