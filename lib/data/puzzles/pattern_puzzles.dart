import '../../domain/models/puzzle.dart';
import 'difficulty.dart';
import 'token_bank.dart';

List<Puzzle> buildPatternPuzzles() {
  final rules = <_PatternRule>[
    _PatternRule(
      title: 'Color Wheel',
      hint: 'The shape never changes.',
      explanation:
          'The tile stays a circle. The color repeats every three tiles: violet, mint, gold.',
      step: (step) => TokenSpec(TokenShape.circle, step % 3),
    ),
    _PatternRule(
      title: 'Shape March',
      hint: 'The color never changes.',
      explanation:
          'The color stays mint. The shape advances one step each tile and repeats after four shapes.',
      step: (step) => TokenSpec(TokenShape.values[step % 4], 1),
    ),
    _PatternRule(
      title: 'Two Threads',
      hint: 'Two properties are changing, each on its own cycle.',
      explanation:
          'The shape repeats every three tiles, while the color alternates every tile.',
      step: (step) => TokenSpec(TokenShape.values[step % 3], step % 2),
    ),
    _PatternRule(
      title: 'Turning Diamond',
      hint: 'Only the turn changes.',
      explanation:
          'The tile stays a gold diamond. Each step turns it by one quarter.',
      step: (step) => TokenSpec(TokenShape.diamond, 2, step % 4),
    ),
    _PatternRule(
      title: 'Alternating Pair',
      hint: 'The shapes come in a repeating pair.',
      explanation:
          'The tiles alternate between a circle and a rounded square, starting with a circle. The color advances one step each tile.',
      step: (step) => TokenSpec(
        step.isEven ? TokenShape.circle : TokenShape.roundedSquare,
        step % 5,
      ),
    ),
    _PatternRule(
      title: 'Star Shift',
      hint: 'Only the color changes, and it skips one palette step.',
      explanation:
          'The tile stays a star. The color jumps two steps ahead on every tile.',
      step: (step) => TokenSpec(TokenShape.star, (step * 2) % 6),
    ),
    _PatternRule(
      title: 'Slow Change',
      hint: 'The shape stays still for two tiles before it changes.',
      explanation:
          'The shape changes after every two tiles. The color changes on every tile and repeats every three colors.',
      step: (step) => TokenSpec(TokenShape.values[(step ~/ 2) % 5], step % 3),
    ),
    _PatternRule(
      title: 'Double Rule',
      hint: 'The color is constant. Watch the shape and the turn separately.',
      explanation:
          'The shape changes every tile. The color stays sky. The turn changes after every two tiles.',
      step: (step) => TokenSpec(TokenShape.values[step % 6], 4, (step ~/ 2) % 4),
    ),
    _PatternRule(
      title: 'Reverse Hue',
      hint: 'The shape is fixed. The color moves backward.',
      explanation:
          'The tile stays a hexagon. The color walks backward through the palette, then repeats.',
      step: (step) => TokenSpec(TokenShape.hexagon, 5 - (step % 6)),
    ),
    _PatternRule(
      title: 'Offset Tiles',
      hint: 'Shape and color both move forward, but they did not start together.',
      explanation:
          'The shape and the color each advance one step per tile, from different starting points.',
      step: (step) =>
          TokenSpec(TokenShape.values[(step + 2) % 6], (step + 1) % 4),
    ),
    _PatternRule(
      title: 'Even Switch',
      hint: 'Two tiles alternate. Name the first tile before you predict the next.',
      explanation:
          'The first tile is a coral triangle and the next is a peach circle. That pair repeats.',
      step: (step) => step.isEven
          ? const TokenSpec(TokenShape.triangle, 3)
          : const TokenSpec(TokenShape.circle, 5),
    ),
    _PatternRule(
      title: 'Counting Back',
      hint: 'The shapes run backward through the shape list.',
      explanation:
          'The shape walks backward through diamond, triangle, rounded square, and circle, then repeats. The color jumps three steps each tile.',
      step: (step) => TokenSpec(
        TokenShape.values[3 - (step % 4)],
        (step * 3) % 6,
      ),
    ),
    _PatternRule(
      title: 'Soft Squares',
      hint: 'The shape stays the same while the color walks forward.',
      explanation:
          'The tile stays a rounded square. The color advances every tile, and the turn flips between upright and a quarter turn.',
      step: (step) => TokenSpec(TokenShape.roundedSquare, step % 6, step % 2),
    ),
    _PatternRule(
      title: 'Squared Step',
      hint: 'Square the step number, starting at zero, then wrap around the six shapes.',
      explanation:
          'The shape index is the square of the step, wrapped around six shapes. The color starts at sky and then advances.',
      step: (step) => TokenSpec(
        TokenShape.values[(step * step) % 6],
        (step + 4) % 6,
      ),
      shown: 6,
    ),
    _PatternRule(
      title: 'Split Signal',
      hint: 'Stars and triangles alternate. The color changes more slowly than the turn.',
      explanation:
          'Even steps are stars and odd steps are triangles. The color changes every two tiles, and each tile adds a quarter turn.',
      step: (step) => TokenSpec(
        step.isEven ? TokenShape.star : TokenShape.triangle,
        (step ~/ 2) % 6,
        step % 4,
      ),
      shown: 6,
    ),
    _PatternRule(
      title: 'Braided Rule',
      hint: 'Shape and color each use only five entries, with different step sizes.',
      explanation:
          'The shape moves one step along the first five shapes. The color moves two steps along the first five colors. The turn cycles through three positions.',
      step: (step) => TokenSpec(
        TokenShape.values[(step + 1) % 5],
        (step * 2) % 5,
        step % 3,
      ),
      shown: 6,
    ),
    _PatternRule(
      title: 'Expert Weave',
      hint: 'Shape, color, and turn each have a different step size.',
      explanation:
          'The shape advances by three, the color advances by five, and the turn advances by two.',
      step: (step) => TokenSpec(
        TokenShape.values[(step * 3) % 6],
        (step * 5) % 6,
        (step * 2) % 4,
      ),
      shown: 6,
    ),
  ];

  return [
    for (var index = 0; index < rules.length; index++)
      _build(rules[index], index, rules.length),
  ];
}

Puzzle _build(_PatternRule rule, int index, int count) {
  final shown = <TokenSpec>[
    for (var step = 0; step < rule.shown; step++) rule.step(step),
  ];
  final answer = rule.step(rule.shown);
  final choices = shuffledTokenChoices(answer, 90 + index);
  return ChoicePuzzle(
    level: 0,
    category: PuzzleCategory.pattern,
    difficulty: scaledDifficulty(index, count),
    title: rule.title,
    prompt: 'Which tile continues the pattern?',
    hint: rule.hint,
    explanation: rule.explanation,
    layout: ChoiceLayout.pattern,
    options: labelsFor(choices.options),
    correctIndex: choices.correctIndex,
    leadTokens: shown,
    optionTokens: choices.options,
  );
}

class _PatternRule {
  const _PatternRule({
    required this.title,
    required this.hint,
    required this.explanation,
    required this.step,
    this.shown = 5,
  });

  final String title;
  final String hint;
  final String explanation;
  final TokenSpec Function(int step) step;
  final int shown;
}
