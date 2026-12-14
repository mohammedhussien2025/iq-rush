enum PuzzleCategory {
  logic('Logic', 'Deduce what must be true.'),
  number('Numbers', 'Calculate, continue, and compare.'),
  pattern('Patterns', 'Spot the rule and extend it.'),
  memory('Memory', 'Watch a sequence, then repeat it.'),
  word('Words', 'Unscramble, compare, and recall.'),
  visual('Visual', 'Read shapes, counts, and mismatches.');

  const PuzzleCategory(this.label, this.tagline);

  final String label;
  final String tagline;
}

enum TokenShape {
  circle('circle'),
  roundedSquare('rounded square'),
  triangle('triangle'),
  diamond('diamond'),
  hexagon('hexagon'),
  star('star');

  const TokenShape(this.label);

  final String label;
}

enum ChoiceLayout { text, pattern, count, matrix }

class TokenSpec {
  const TokenSpec(this.shape, this.color, [this.rotationTurns = 0]);

  final TokenShape shape;
  final int color;
  final int rotationTurns;

  @override
  bool operator ==(Object other) {
    return other is TokenSpec &&
        other.shape == shape &&
        other.color == color &&
        other.rotationTurns == rotationTurns;
  }

  @override
  int get hashCode => Object.hash(shape, color, rotationTurns);
}

const tokenColorNames = <String>[
  'violet',
  'mint',
  'gold',
  'coral',
  'sky',
  'peach',
];

String describeToken(TokenSpec token) {
  final turn = switch (token.rotationTurns % 4) {
    1 => ', quarter turn',
    2 => ', half turn',
    3 => ', three-quarter turn',
    _ => '',
  };
  return '${tokenColorNames[token.color]} ${token.shape.label}$turn';
}

sealed class Puzzle {
  const Puzzle({
    required this.level,
    required this.category,
    required this.difficulty,
    required this.title,
    required this.prompt,
    required this.hint,
    required this.explanation,
  });

  final int level;
  final PuzzleCategory category;
  final int difficulty;
  final String title;
  final String prompt;
  final String hint;
  final String explanation;

  Puzzle copyWithLevel(int level);
}

class ChoicePuzzle extends Puzzle {
  const ChoicePuzzle({
    required super.level,
    required super.category,
    required super.difficulty,
    required super.title,
    required super.prompt,
    required super.hint,
    required super.explanation,
    required this.layout,
    required this.options,
    required this.correctIndex,
    this.leadTokens = const [],
    this.optionTokens = const [],
  });

  final ChoiceLayout layout;
  final List<String> options;
  final int correctIndex;
  final List<TokenSpec> leadTokens;
  final List<TokenSpec> optionTokens;

  @override
  ChoicePuzzle copyWithLevel(int level) {
    return ChoicePuzzle(
      level: level,
      category: category,
      difficulty: difficulty,
      title: title,
      prompt: prompt,
      hint: hint,
      explanation: explanation,
      layout: layout,
      options: options,
      correctIndex: correctIndex,
      leadTokens: leadTokens,
      optionTokens: optionTokens,
    );
  }
}

class NumericPuzzle extends Puzzle {
  const NumericPuzzle({
    required super.level,
    required super.category,
    required super.difficulty,
    required super.title,
    required super.prompt,
    required super.hint,
    required super.explanation,
    required this.correct,
  });

  final int correct;

  @override
  NumericPuzzle copyWithLevel(int level) {
    return NumericPuzzle(
      level: level,
      category: category,
      difficulty: difficulty,
      title: title,
      prompt: prompt,
      hint: hint,
      explanation: explanation,
      correct: correct,
    );
  }
}

class TextPuzzle extends Puzzle {
  const TextPuzzle({
    required super.level,
    required super.category,
    required super.difficulty,
    required super.title,
    required super.prompt,
    required super.hint,
    required super.explanation,
    required this.correct,
  });

  final String correct;

  @override
  TextPuzzle copyWithLevel(int level) {
    return TextPuzzle(
      level: level,
      category: category,
      difficulty: difficulty,
      title: title,
      prompt: prompt,
      hint: hint,
      explanation: explanation,
      correct: correct,
    );
  }
}

class SequencePuzzle extends Puzzle {
  const SequencePuzzle({
    required super.level,
    required super.category,
    required super.difficulty,
    required super.title,
    required super.prompt,
    required super.hint,
    required super.explanation,
    required this.palette,
    required this.sequence,
    required this.revealMs,
  });

  final List<TokenSpec> palette;
  final List<int> sequence;
  final int revealMs;

  @override
  SequencePuzzle copyWithLevel(int level) {
    return SequencePuzzle(
      level: level,
      category: category,
      difficulty: difficulty,
      title: title,
      prompt: prompt,
      hint: hint,
      explanation: explanation,
      palette: palette,
      sequence: sequence,
      revealMs: revealMs,
    );
  }
}

class GridPuzzle extends Puzzle {
  const GridPuzzle({
    required super.level,
    required super.category,
    required super.difficulty,
    required super.title,
    required super.prompt,
    required super.hint,
    required super.explanation,
    required this.gridSize,
    required this.cells,
    required this.correctIndex,
  });

  final int gridSize;
  final List<TokenSpec> cells;
  final int correctIndex;

  @override
  GridPuzzle copyWithLevel(int level) {
    return GridPuzzle(
      level: level,
      category: category,
      difficulty: difficulty,
      title: title,
      prompt: prompt,
      hint: hint,
      explanation: explanation,
      gridSize: gridSize,
      cells: cells,
      correctIndex: correctIndex,
    );
  }
}
