import 'dart:math';

import '../../domain/models/puzzle.dart';
import 'difficulty.dart';
import 'token_bank.dart';

List<Puzzle> buildVisualPuzzles() {
  const oddTitles = <String>[
    'Odd Color',
    'Odd Shape',
    'Odd Turn',
    'Quiet Mismatch',
    'Wider Field',
    'Small Difference',
    'Turned Tile',
    'Hidden Break',
  ];
  const countTitles = <String>[
    'Triangle Count',
    'Circle Count',
    'Star Count',
    'Diamond Count',
  ];
  const matrixTitles = <String>[
    'Matrix Corner',
    'Next Cell',
    'Row and Column',
    'Final Tile',
  ];

  final puzzles = <Puzzle>[
    for (var index = 0; index < oddTitles.length; index++)
      _oddGrid(index, oddTitles[index]),
    for (var index = 0; index < countTitles.length; index++)
      _countGroup(index, countTitles[index]),
    for (var index = 0; index < matrixTitles.length; index++)
      _matrix(index, matrixTitles[index]),
  ];
  return [
    for (var index = 0; index < puzzles.length; index++)
      _withDifficulty(puzzles[index], index, puzzles.length),
  ];
}

Puzzle _withDifficulty(Puzzle puzzle, int index, int count) {
  final difficulty = scaledDifficulty(index, count);
  return switch (puzzle) {
    ChoicePuzzle choice => ChoicePuzzle(
      level: 0,
      category: choice.category,
      difficulty: difficulty,
      title: choice.title,
      prompt: choice.prompt,
      hint: choice.hint,
      explanation: choice.explanation,
      layout: choice.layout,
      options: choice.options,
      correctIndex: choice.correctIndex,
      leadTokens: choice.leadTokens,
      optionTokens: choice.optionTokens,
    ),
    GridPuzzle grid => GridPuzzle(
      level: 0,
      category: grid.category,
      difficulty: difficulty,
      title: grid.title,
      prompt: grid.prompt,
      hint: grid.hint,
      explanation: grid.explanation,
      gridSize: grid.gridSize,
      cells: grid.cells,
      correctIndex: grid.correctIndex,
    ),
    _ => puzzle,
  };
}

GridPuzzle _oddGrid(int index, String title) {
  final size = index < 4 ? 3 : 4;
  final mode = index % 3;
  final base = TokenSpec(TokenShape.values[index % TokenShape.values.length], index % 6);
  final odd = switch (mode) {
    0 => TokenSpec(base.shape, (base.color + 1) % 6, base.rotationTurns),
    1 => TokenSpec(
      TokenShape.values[(base.shape.index + 1) % TokenShape.values.length],
      base.color,
      base.rotationTurns,
    ),
    _ => TokenSpec(base.shape, base.color, (base.rotationTurns + 1) % 4),
  };
  final oddIndex = (index * 3 + 1) % (size * size);
  final cells = List<TokenSpec>.generate(
    size * size,
    (cell) => cell == oddIndex ? odd : base,
    growable: false,
  );
  final difference = switch (mode) {
    0 => 'color',
    1 => 'shape',
    _ => 'turn',
  };
  return GridPuzzle(
    level: 0,
    category: PuzzleCategory.visual,
    difficulty: 1,
    title: title,
    prompt: 'Tap the tile that breaks the pattern.',
    hint: 'Most of the tiles are identical. Compare $difference as well as the obvious traits.',
    explanation:
        'Every tile matches except the one in row ${oddIndex ~/ size + 1}, column ${oddIndex % size + 1}. Its $difference is different.',
    gridSize: size,
    cells: cells,
    correctIndex: oddIndex,
  );
}

ChoicePuzzle _countGroup(int index, String title) {
  const targets = <TokenShape>[
    TokenShape.triangle,
    TokenShape.circle,
    TokenShape.star,
    TokenShape.diamond,
  ];
  final target = targets[index];
  final random = Random(300 + index);
  final total = 8 + index;
  final pile = List<TokenSpec>.generate(total, (item) {
    return TokenSpec(
      TokenShape.values[random.nextInt(TokenShape.values.length)],
      random.nextInt(6),
      random.nextInt(2),
    );
  });
  if (!pile.any((token) => token.shape == target)) {
    pile[0] = TokenSpec(target, pile[0].color, pile[0].rotationTurns);
  }
  final count = pile.where((token) => token.shape == target).length;
  final wrong = <int>[];
  var step = 1;
  while (wrong.length < 3) {
    final candidate = count + step;
    if (candidate >= 0 && candidate != count && !wrong.contains(candidate)) {
      wrong.add(candidate);
    }
    step = step > 0 ? -step : -step + 1;
  }
  final options = <int>[count, ...wrong]..shuffle(Random(700 + index));
  return ChoicePuzzle(
    level: 0,
    category: PuzzleCategory.visual,
    difficulty: 1,
    title: title,
    prompt: 'How many ${target.label} tiles are in this group?',
    hint: 'Count only the named shape. Ignore color and turn.',
    explanation: 'There are $count ${target.label} tiles in the group.',
    layout: ChoiceLayout.count,
    options: options.map((value) => '$value').toList(growable: false),
    correctIndex: options.indexOf(count),
    leadTokens: pile,
  );
}

ChoicePuzzle _matrix(int index, String title) {
  final shape = TokenShape.values[index % TokenShape.values.length];
  final color = (index + 2) % 6;
  final topLeft = TokenSpec(shape, color);
  final topRight = TokenSpec(shape, (color + 1) % 6);
  final bottomLeft = TokenSpec(
    TokenShape.values[(shape.index + 1) % TokenShape.values.length],
    color,
  );
  final answer = TokenSpec(
    TokenShape.values[(shape.index + 1) % TokenShape.values.length],
    (color + 1) % 6,
  );
  final choices = shuffledTokenChoices(answer, 1200 + index);
  return ChoicePuzzle(
    level: 0,
    category: PuzzleCategory.visual,
    difficulty: 1,
    title: title,
    prompt:
        'Moving right changes the color by one step. Moving down changes the shape by one step. Which tile fills the empty corner?',
    hint: 'Apply the horizontal change and the vertical change together.',
    explanation:
        'The empty corner keeps the lower shape and the right-hand color: ${describeToken(answer)}.',
    layout: ChoiceLayout.matrix,
    options: labelsFor(choices.options),
    correctIndex: choices.correctIndex,
    leadTokens: [topLeft, topRight, bottomLeft],
    optionTokens: choices.options,
  );
}
