import 'models/puzzle.dart';

bool isCorrectAnswer(Puzzle puzzle, String raw) {
  return switch (puzzle) {
    ChoicePuzzle choice => raw.trim() == '${choice.correctIndex}',
    NumericPuzzle numeric => raw.trim() == '${numeric.correct}',
    TextPuzzle text => raw.trim().toUpperCase() == text.correct.toUpperCase(),
    SequencePuzzle sequence => raw.trim() == sequence.sequence.join('-'),
    GridPuzzle grid => raw.trim() == '${grid.correctIndex}',
  };
}

String nudgeText(Puzzle puzzle) {
  return switch (puzzle) {
    NumericPuzzle numeric =>
      'The answer is ${numeric.correct.isEven ? 'even' : 'odd'}.',
    TextPuzzle text => 'The answer starts with ${text.correct[0]}.',
    SequencePuzzle sequence =>
      'The sequence has ${sequence.sequence.length} steps. Watch it once more.',
    GridPuzzle grid =>
      'The odd tile is in row ${grid.correctIndex ~/ grid.gridSize + 1}.',
    ChoicePuzzle _ => 'One incorrect choice has been removed.',
  };
}

int? firstRemovableChoice(ChoicePuzzle puzzle, Set<int> hidden) {
  for (var index = 0; index < puzzle.options.length; index++) {
    if (index != puzzle.correctIndex && !hidden.contains(index)) {
      return index;
    }
  }
  return null;
}
