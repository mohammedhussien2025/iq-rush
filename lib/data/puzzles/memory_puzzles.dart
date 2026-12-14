import 'dart:math';

import '../../domain/models/puzzle.dart';
import 'difficulty.dart';

List<Puzzle> buildMemoryPuzzles() {
  const titles = <String>[
    'First Glance',
    'Color Echo',
    'Three Beats',
    'Quiet Watch',
    'Second Look',
    'Longer Line',
    'Fading Trace',
    'Careful Eyes',
    'Five Notes',
    'Swift Flash',
    'Hidden Order',
    'Bright Recall',
    'Deep Trace',
    'Narrow Window',
    'Six Signals',
    'Steady Recall',
    'Master Echo',
  ];

  return [
    for (var index = 0; index < titles.length; index++)
      _memoryPuzzle(index, titles[index], titles.length),
  ];
}

SequencePuzzle _memoryPuzzle(int index, String title, int count) {
  final draft = memoryDraft(index);
  final described = draft.sequence
      .map((item) => describeToken(draft.palette[item]))
      .join(', then ');
  return SequencePuzzle(
    level: 0,
    category: PuzzleCategory.memory,
    difficulty: scaledDifficulty(index, count),
    title: title,
    prompt: 'Watch the highlighted tiles, then repeat them in the same order.',
    hint: 'Chunk the flashes into pairs while you watch.',
    explanation: 'The sequence was $described.',
    palette: draft.palette,
    sequence: draft.sequence,
    revealMs: draft.revealMs,
  );
}

MemoryDraft memoryDraft(int index) {
  final length = 3 + (index * 4) ~/ 16;
  final kinds = 4 + index ~/ 6;
  final random = Random(800 + index);
  final palette = List<TokenSpec>.generate(
    kinds,
    (item) => TokenSpec(TokenShape.values[item], item),
    growable: false,
  );
  final sequence = List<int>.generate(
    length,
    (_) => random.nextInt(kinds),
    growable: false,
  );
  final revealMs = (760 - index * 22).clamp(380, 760);
  return MemoryDraft(
    palette: palette,
    sequence: sequence,
    revealMs: revealMs,
  );
}

class MemoryDraft {
  const MemoryDraft({
    required this.palette,
    required this.sequence,
    required this.revealMs,
  });

  final List<TokenSpec> palette;
  final List<int> sequence;
  final int revealMs;
}
