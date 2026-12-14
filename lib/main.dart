import 'puzzle_screen.dart';
import 'package:flutter/material.dart';

import 'data/storage/progress_store.dart';
import 'domain/models/player_progress.dart';
import 'state/game_controller.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const IQRushApp());
}

class IQRushApp extends StatelessWidget {
  const IQRushApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'IQ Rush',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0B1020),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF8B7CFF),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const GameLoader(),
    );
  }
}

class GameLoader extends StatefulWidget {
  const GameLoader({super.key});

  @override
  State<GameLoader> createState() => _GameLoaderState();
}

class _GameLoaderState extends State<GameLoader> {
  late final Future<GameController> _game;

  @override
  void initState() {
    super.initState();
    _game = _initializeGame();
  }

  Future<GameController> _initializeGame() async {
    final store = SharedPrefsProgressStore();
    final progress = await store.load();

    return GameController(
      store: store,
      progress: progress,
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<GameController>(
      future: _game,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        if (snapshot.hasError || !snapshot.hasData) {
          return const Scaffold(
            body: Center(
              child: Text('Unable to load the game.'),
            ),
          );
        }

        return HomeScreen(controller: snapshot.data!);
      },
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.controller});

  final GameController controller;

  static const Color purple = Color(0xFF8B7CFF);
  static const Color panel = Color(0xFF151D32);

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final progress = controller.progress;
        final total = controller.campaign.length;
        final cleared = progress.clearedLevels.length;
        final nextLevel = progress.nextLevel;

        return Scaffold(
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 46,
                        height: 46,
                        decoration: BoxDecoration(
                          color: purple.withOpacity(0.18),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: const Icon(
                          Icons.psychology_alt_rounded,
                          color: purple,
                          size: 29,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'IQ RUSH',
                            style: TextStyle(
                              fontSize: 21,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 2,
                            ),
                          ),
                          Text(
                            'TRAIN YOUR BRAIN',
                            style: TextStyle(
                              color: Colors.white54,
                              fontSize: 9,
                              letterSpacing: 2,
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 13,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: panel,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: Colors.white10),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.monetization_on_rounded,
                              color: Color(0xFFFFC857),
                              size: 20,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              '${progress.coins}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 32),

                  const Text(
                    'READY TO',
                    style: TextStyle(
                      color: Colors.white60,
                      fontSize: 13,
                      letterSpacing: 3,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 3),
                  const Text(
                    'Challenge Your Mind?',
                    style: TextStyle(
                      fontSize: 29,
                      height: 1.2,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 9),
                  const Text(
                    'Solve puzzles, unlock levels and become a genius.',
                    style: TextStyle(
                      color: Colors.white54,
                      fontSize: 13,
                    ),
                  ),

                  const SizedBox(height: 25),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(21),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFF5145B8),
                          Color(0xFF29265D),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              Icons.bolt_rounded,
                              color: Color(0xFFFFD36A),
                              size: 23,
                            ),
                            const SizedBox(width: 7),
                            const Text(
                              'YOUR JOURNEY',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.5,
                                fontSize: 11,
                              ),
                            ),
                            const Spacer(),
                            Text(
                              '$cleared / $total',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 19),
                        Text(
                          cleared == total
                              ? 'Campaign completed!'
                              : 'Level $nextLevel awaits you',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(height: 14),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: LinearProgressIndicator(
                            value: total == 0 ? 0 : cleared / total,
                            minHeight: 9,
                            backgroundColor: Colors.white24,
                            color: const Color(0xFFFFD36A),
                          ),
                        ),
                        const SizedBox(height: 18),
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: FilledButton(
                            onPressed: () {
  if (cleared == total) {
    _showMessage(
      context,
      'You completed the campaign!',
    );
  } else {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PuzzleScreen(
          controller: controller,
          level: nextLevel,
        ),
      ),
    );
  }
},
                            style: FilledButton.styleFrom(
                              backgroundColor: const Color(0xFFFFD36A),
                              foregroundColor: const Color(0xFF211B43),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text(
                                  'CONTINUE',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: 1,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                const Icon(Icons.arrow_forward_rounded),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 28),

                  Row(
                    children: [
                      _StatCard(
                        icon: Icons.check_circle_rounded,
                        value: '$cleared',
                        label: 'COMPLETED',
                        color: const Color(0xFF5DE0B1),
                      ),
                      const SizedBox(width: 10),
                      _StatCard(
                        icon: Icons.local_fire_department_rounded,
                        value: '${progress.dailyStreak}',
                        label: 'DAILY STREAK',
                        color: const Color(0xFFFF9B65),
                      ),
                      const SizedBox(width: 10),
                      _StatCard(
                        icon: Icons.emoji_events_rounded,
                        value: '${progress.achievementIds.length}',
                        label: 'BADGES',
                        color: const Color(0xFFFFD36A),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  const Text(
                    'PUZZLE CATEGORIES',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.3,
                    ),
                  ),
                  const SizedBox(height: 14),

                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 1.65,
                    children: const [
                      _CategoryCard(
                        icon: Icons.lightbulb_rounded,
                        title: 'LOGIC',
                        subtitle: 'Think smarter',
                        color: Color(0xFF8B7CFF),
                      ),
                      _CategoryCard(
                        icon: Icons.calculate_rounded,
                        title: 'NUMBERS',
                        subtitle: 'Test your math',
                        color: Color(0xFF55C7E8),
                      ),
                      _CategoryCard(
                        icon: Icons.grid_view_rounded,
                        title: 'PATTERNS',
                        subtitle: 'Find the rule',
                        color: Color(0xFFFFB45E),
                      ),
                      _CategoryCard(
                        icon: Icons.memory_rounded,
                        title: 'MEMORY',
                        subtitle: 'Train your focus',
                        color: Color(0xFF5DE0B1),
                      ),
                      _CategoryCard(
                        icon: Icons.text_fields_rounded,
                        title: 'WORDS',
                        subtitle: 'Play with words',
                        color: Color(0xFFFF7FAD),
                      ),
                      _CategoryCard(
                        icon: Icons.visibility_rounded,
                        title: 'VISUAL',
                        subtitle: 'Observe and solve',
                        color: Color(0xFFB69CFF),
                      ),
                    ],
                  ),

                  const SizedBox(height: 28),

                  const Text(
                    'YOUR LEVELS',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.3,
                    ),
                  ),
                  const SizedBox(height: 14),

                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: total,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 5,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      childAspectRatio: 1,
                    ),
                    itemBuilder: (context, index) {
                      final level = index + 1;
                      final isCleared = progress.isCleared(level);
                      final isUnlocked = level <= nextLevel;

                      return InkWell(
                        borderRadius: BorderRadius.circular(13),
                        onTap: isUnlocked
                            ? () => _showLevelInfo(context, level)
                            : null,
                        child: Container(
                          decoration: BoxDecoration(
                            color: isCleared
                                ? const Color(0xFF164D45)
                                : isUnlocked
                                    ? const Color(0xFF252345)
                                    : panel,
                            borderRadius: BorderRadius.circular(13),
                            border: Border.all(
                              color: isCleared
                                  ? const Color(0xFF5DE0B1)
                                  : isUnlocked
                                      ? purple.withOpacity(0.5)
                                      : Colors.white10,
                            ),
                          ),
                          child: Center(
                            child: isCleared
                                ? const Icon(
                                    Icons.check_rounded,
                                    color: Color(0xFF5DE0B1),
                                  )
                                : isUnlocked
                                    ? Text(
                                        '$level',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15,
                                        ),
                                      )
                                    : const Icon(
                                        Icons.lock_rounded,
                                        size: 16,
                                        color: Colors.white30,
                                      ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _showLevelInfo(BuildContext context, int level) {
    final puzzle = controller.puzzleByLevel(level);

    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF151D32),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(25),
        ),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'LEVEL $level',
                style: const TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Category: ${puzzle.category.name.toUpperCase()}',
                style: const TextStyle(color: Colors.white70),
              ),
              const SizedBox(height: 8),
              const Text(
                'Your next brain challenge is waiting.',
                style: TextStyle(color: Colors.white54),
              ),
              const SizedBox(height: 20),
              const Text(
                'The puzzle screen will be connected in the next step.',
                style: TextStyle(
                  color: Color(0xFFB8ADFF),
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('GOT IT'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String value;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 5),
        decoration: BoxDecoration(
          color: const Color(0xFF151D32),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white10),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 8,
                color: Colors.white54,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF151D32),
        borderRadius: BorderRadius.circular(17),
        border: Border.all(color: Colors.white10),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 27),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 9,
                    color: Colors.white54,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
