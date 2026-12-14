import 'dart:math';

import '../../domain/models/puzzle.dart';
import 'token_bank.dart';

Puzzle buildDailyPuzzle(DateTime date) {
  final day = DateTime(date.year, date.month, date.day);
  final index = day.difference(DateTime(2024, 1, 1)).inDays;
  final slot = index % 6;
  final difficulty = 2 + (index.abs() % 3);
  return switch (slot) {
    0 => _logic(index, difficulty),
    1 => _number(index, difficulty),
    2 => _pattern(index, difficulty),
    3 => _memory(index, difficulty),
    4 => _word(index, difficulty),
    _ => _visual(index, difficulty),
  };
}

ChoicePuzzle _logic(int index, int difficulty) {
  const bank = <_DailyChoice>[
    _DailyChoice(
      title: 'Brass Key',
      prompt:
          'Only silver keys open the north door. This key is brass. Can it open the north door?',
      hint: 'The rule allows silver keys and no others.',
      explanation: 'The north door accepts only silver keys, so a brass key cannot open it.',
      options: ['Yes', 'No', 'Only at night', 'The rule does not say'],
      correctIndex: 1,
    ),
    _DailyChoice(
      title: 'Arrival Line',
      prompt: 'Nora arrives before Omar. Omar arrives before Lila. Who arrives last?',
      hint: 'Put the three names in arrival order.',
      explanation: 'Nora is first, Omar is second, and Lila arrives last.',
      options: ['Nora', 'Omar', 'Lila', 'They arrive together'],
      correctIndex: 2,
    ),
    _DailyChoice(
      title: 'Tile Draw',
      prompt:
          'A bag holds 3 red tiles and 2 blue tiles. You draw one tile without looking. Which result is more likely?',
      hint: 'Compare how many tiles of each color are in the bag.',
      explanation: 'There are more red tiles than blue tiles, so red is more likely.',
      options: ['Blue', 'Red', 'Both are equal', 'Neither color'],
      correctIndex: 1,
    ),
    _DailyChoice(
      title: 'Silent Bell',
      prompt:
          'If the bell rings, class has started. Class has not started. What must be true?',
      hint: 'If the result is absent, the stated cause is absent too.',
      explanation: 'Class has not started, so the bell has not rung.',
      options: [
        'The bell rang',
        'The bell has not rung',
        'Class has started',
        'The bell is broken',
      ],
      correctIndex: 1,
    ),
    _DailyChoice(
      title: 'Middle Chair',
      prompt: 'Five chairs stand in a row. Kim sits in the middle chair. How many chairs are to Kim\'s left?',
      hint: 'The middle chair of five has the same number of chairs on each side.',
      explanation: 'Two chairs sit to the left of the middle chair, and two sit to the right.',
      options: ['1', '2', '3', '5'],
      correctIndex: 1,
    ),
    _DailyChoice(
      title: 'Unfolded Paper',
      prompt:
          'All maps in this drawer are folded. This paper is in the drawer, and it is not a map. Which statement is certain?',
      hint: 'The folding rule names maps, not every paper in the drawer.',
      explanation:
          'The rule does not force a non-map paper to be folded, so it might be unfolded.',
      options: [
        'The paper is folded',
        'The paper is not folded',
        'The paper might be unfolded',
        'The paper is a map',
      ],
      correctIndex: 2,
    ),
  ];
  final item = bank[(index ~/ 6) % bank.length];
  return ChoicePuzzle(
    level: 0,
    category: PuzzleCategory.logic,
    difficulty: difficulty,
    title: item.title,
    prompt: item.prompt,
    hint: item.hint,
    explanation: item.explanation,
    layout: ChoiceLayout.text,
    options: item.options,
    correctIndex: item.correctIndex,
  );
}

NumericPuzzle _number(int index, int difficulty) {
  final start = 2 + (index % 8);
  final step = 2 + (index % 5);
  final shown = List<int>.generate(4, (item) => start + item * step);
  final next = start + 4 * step;
  return NumericPuzzle(
    level: 0,
    category: PuzzleCategory.number,
    difficulty: difficulty,
    title: 'Daily Sequence',
    prompt: 'What number comes next? ${shown.join(', ')}, ?',
    hint: 'The gap between neighbors stays the same.',
    explanation:
        'Each number increases by $step. ${shown.last} + $step = $next.',
    correct: next,
  );
}

ChoicePuzzle _pattern(int index, int difficulty) {
  TokenSpec stepOf(int step) {
    return TokenSpec(
      TokenShape.values[step % 4],
      (step + index) % 6,
      step % 3,
    );
  }

  final lead = <TokenSpec>[for (var step = 0; step < 5; step++) stepOf(step)];
  final answer = stepOf(5);
  final choices = shuffledTokenChoices(answer, 5000 + index);
  return ChoicePuzzle(
    level: 0,
    category: PuzzleCategory.pattern,
    difficulty: difficulty,
    title: 'Daily Pattern',
    prompt: 'Which tile continues the pattern?',
    hint: 'Track the shape, the color, and the turn as separate cycles.',
    explanation:
        'The shape repeats every four tiles, the color advances one step, and the turn cycles through three positions. The next tile is ${describeToken(answer)}.',
    layout: ChoiceLayout.pattern,
    options: labelsFor(choices.options),
    correctIndex: choices.correctIndex,
    leadTokens: lead,
    optionTokens: choices.options,
  );
}

SequencePuzzle _memory(int index, int difficulty) {
  final random = Random(4000 + index);
  final palette = List<TokenSpec>.generate(
    4,
    (item) => TokenSpec(TokenShape.values[item], item),
    growable: false,
  );
  final sequence = List<int>.generate(4, (_) => random.nextInt(4), growable: false);
  final described = sequence.map((item) => describeToken(palette[item])).join(', then ');
  return SequencePuzzle(
    level: 0,
    category: PuzzleCategory.memory,
    difficulty: difficulty,
    title: 'Daily Echo',
    prompt: 'Watch the four flashes, then repeat them in order.',
    hint: 'Name each tile quietly as it lights up.',
    explanation: 'The sequence was $described.',
    palette: palette,
    sequence: sequence,
    revealMs: 620,
  );
}

TextPuzzle _word(int index, int difficulty) {
  const bank = <_DailyWord>[
    _DailyWord('N O L E M', 'MELON', 'a sweet fruit'),
    _DailyWord('R E V I R', 'RIVER', 'water flowing through the land'),
    _DailyWord('T E N A L P', 'PLANET', 'a world that orbits a star'),
    _DailyWord('E L T S A C', 'CASTLE', 'a fortified home'),
    _DailyWord('E G D I R B', 'BRIDGE', 'a structure that carries a road over water'),
    _DailyWord('R E V L I S', 'SILVER', 'a shiny gray metal'),
  ];
  final item = bank[(index ~/ 6) % bank.length];
  return TextPuzzle(
    level: 0,
    category: PuzzleCategory.word,
    difficulty: difficulty,
    title: 'Daily Letters',
    prompt: 'Unscramble the letters ${item.letters}. Clue: ${item.clue}.',
    hint: 'The answer starts with ${item.answer[0]}.',
    explanation: 'The letters rearrange into ${item.answer}.',
    correct: item.answer,
  );
}

GridPuzzle _visual(int index, int difficulty) {
  final size = 3;
  final base = TokenSpec(TokenShape.values[index.abs() % 6], index.abs() % 6);
  final odd = TokenSpec(base.shape, (base.color + 2) % 6, (base.rotationTurns + 1) % 4);
  final oddIndex = (index.abs() * 5 + 2) % 9;
  final cells = List<TokenSpec>.generate(
    9,
    (cell) => cell == oddIndex ? odd : base,
    growable: false,
  );
  return GridPuzzle(
    level: 0,
    category: PuzzleCategory.visual,
    difficulty: difficulty,
    title: 'Daily Mismatch',
    prompt: 'Tap the tile that does not match the others.',
    hint: 'Check the color and the turn. Most tiles share both.',
    explanation:
        'The mismatched tile is in row ${oddIndex ~/ size + 1}, column ${oddIndex % size + 1}.',
    gridSize: size,
    cells: cells,
    correctIndex: oddIndex,
  );
}

class _DailyChoice {
  const _DailyChoice({
    required this.title,
    required this.prompt,
    required this.hint,
    required this.explanation,
    required this.options,
    required this.correctIndex,
  });

  final String title;
  final String prompt;
  final String hint;
  final String explanation;
  final List<String> options;
  final int correctIndex;
}

class _DailyWord {
  const _DailyWord(this.letters, this.answer, this.clue);

  final String letters;
  final String answer;
  final String clue;
}
