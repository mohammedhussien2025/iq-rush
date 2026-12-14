import '../../domain/models/puzzle.dart';
import 'logic_puzzles.dart';
import 'memory_puzzles.dart';
import 'number_puzzles.dart';
import 'pattern_puzzles.dart';
import 'visual_puzzles.dart';
import 'word_puzzles.dart';

List<Puzzle> buildCampaign() {
  final buckets = <PuzzleCategory, List<Puzzle>>{
    PuzzleCategory.logic: buildLogicPuzzles(),
    PuzzleCategory.number: buildNumberPuzzles(),
    PuzzleCategory.pattern: buildPatternPuzzles(),
    PuzzleCategory.memory: buildMemoryPuzzles(),
    PuzzleCategory.word: buildWordPuzzles(),
    PuzzleCategory.visual: buildVisualPuzzles(),
  };
  const cycle = <PuzzleCategory>[
    PuzzleCategory.logic,
    PuzzleCategory.number,
    PuzzleCategory.pattern,
    PuzzleCategory.memory,
    PuzzleCategory.word,
    PuzzleCategory.visual,
  ];
  final cursor = {for (final category in cycle) category: 0};
  final ordered = <Puzzle>[];
  while (ordered.length < 100) {
    var added = false;
    for (final category in cycle) {
      final pool = buckets[category]!;
      final index = cursor[category]!;
      if (index >= pool.length) continue;
      ordered.add(pool[index].copyWithLevel(ordered.length + 1));
      cursor[category] = index + 1;
      added = true;
      if (ordered.length == 100) break;
    }
    if (!added) break;
  }

  if (ordered.length != 100) {
    throw StateError('Expected 100 puzzles, built ${ordered.length}.');
  }
  final levels = ordered.map((puzzle) => puzzle.level).toSet();
  if (levels.length != 100 || levels.first != 1 || !levels.contains(100)) {
    throw StateError('Campaign levels must be numbered from 1 through 100.');
  }
  for (final puzzle in ordered) {
    validatePuzzle(puzzle);
  }
  return List<Puzzle>.unmodifiable(ordered);
}

void validatePuzzle(Puzzle puzzle) {
  if (puzzle.difficulty < 1 || puzzle.difficulty > 5) {
    throw StateError('${puzzle.title} has an invalid difficulty.');
  }
  for (final text in [puzzle.title, puzzle.prompt, puzzle.hint, puzzle.explanation]) {
    if (text.trim().isEmpty) {
      throw StateError('Puzzle ${puzzle.level} is missing text.');
    }
  }
  switch (puzzle) {
    case ChoicePuzzle choice:
      if (choice.options.length < 2 ||
          choice.correctIndex < 0 ||
          choice.correctIndex >= choice.options.length) {
        throw StateError('${choice.title} has an invalid choice answer.');
      }
      if (choice.options.map((item) => item.toLowerCase()).toSet().length !=
          choice.options.length) {
        throw StateError('${choice.title} repeats a choice.');
      }
      if (choice.layout == ChoiceLayout.pattern ||
          choice.layout == ChoiceLayout.matrix) {
        if (choice.leadTokens.isEmpty ||
            choice.optionTokens.length != choice.options.length) {
          throw StateError('${choice.title} is missing pattern tiles.');
        }
        if (choice.optionTokens.toSet().length != choice.optionTokens.length) {
          throw StateError('${choice.title} repeats a tile choice.');
        }
      }
      if (choice.layout == ChoiceLayout.count && choice.leadTokens.isEmpty) {
        throw StateError('${choice.title} has no tiles to count.');
      }
    case NumericPuzzle numeric:
      if (numeric.correct < 0) {
        throw StateError('${numeric.title} has a negative answer.');
      }
    case TextPuzzle text:
      if (!RegExp(r'^[A-Z]+$').hasMatch(text.correct)) {
        throw StateError('${text.title} needs an uppercase letter answer.');
      }
    case SequencePuzzle sequence:
      if (sequence.sequence.isEmpty ||
          sequence.palette.isEmpty ||
          sequence.revealMs < 200 ||
          sequence.sequence.any(
            (item) => item < 0 || item >= sequence.palette.length,
          )) {
        throw StateError('${sequence.title} has an invalid memory sequence.');
      }
    case GridPuzzle grid:
      if (grid.gridSize < 2 ||
          grid.cells.length != grid.gridSize * grid.gridSize ||
          grid.correctIndex < 0 ||
          grid.correctIndex >= grid.cells.length) {
        throw StateError('${grid.title} has an invalid grid.');
      }
      final odd = grid.cells[grid.correctIndex];
      final rest = [
        for (var index = 0; index < grid.cells.length; index++)
          if (index != grid.correctIndex) grid.cells[index],
      ];
      if (rest.any((cell) => cell != rest.first) || rest.first == odd) {
        throw StateError('${grid.title} does not have a single odd tile.');
      }
  }
}
