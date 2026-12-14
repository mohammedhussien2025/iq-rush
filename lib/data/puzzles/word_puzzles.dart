import '../../domain/models/puzzle.dart';
import 'difficulty.dart';

List<Puzzle> buildWordPuzzles() {
  const items = <_WordItem>[
    _WordItem(
      title: 'Night Light',
      prompt: 'Unscramble the letters R T A S. Clue: it shines in the night sky.',
      hint: 'The word rhymes with far.',
      explanation: 'R, T, A, and S rearrange into STAR.',
      correct: 'STAR',
    ),
    _WordItem(
      title: 'Thinking Organ',
      prompt: 'Unscramble the letters N I A R B. Clue: the organ this game trains.',
      hint: 'The word starts with B.',
      explanation: 'N, I, A, R, and B rearrange into BRAIN.',
      correct: 'BRAIN',
    ),
    _WordItem(
      title: 'Sky Drift',
      prompt: 'Unscramble the letters L C O U D. Clue: it floats in the sky.',
      hint: 'The word starts with C.',
      explanation: 'L, C, O, U, and D rearrange into CLOUD.',
      correct: 'CLOUD',
    ),
    _WordItem(
      title: 'Book House',
      prompt: 'Unscramble the letters Y R A R B I L. Clue: a building full of books.',
      hint: 'The word ends with Y.',
      explanation: 'Those letters rearrange into LIBRARY.',
      correct: 'LIBRARY',
    ),
    _WordItem(
      title: 'Writing Tool',
      prompt: 'Unscramble the letters C I L N E P. Clue: you write or draw with it.',
      hint: 'The word ends with L.',
      explanation: 'Those letters rearrange into PENCIL.',
      correct: 'PENCIL',
    ),
    _WordItem(
      title: 'Plant Beds',
      prompt: 'Unscramble the letters N E D R A G. Clue: a place where plants are grown.',
      hint: 'The word starts with G.',
      explanation: 'Those letters rearrange into GARDEN.',
      correct: 'GARDEN',
    ),
    _WordItem(
      title: 'Purpose Path',
      prompt: 'Unscramble the letters T S E U Q. Clue: a journey with a goal.',
      hint: 'The word starts with Q.',
      explanation: 'Those letters rearrange into QUEST.',
      correct: 'QUEST',
    ),
    _WordItem(
      title: 'Two Zeds',
      prompt: 'Unscramble the letters E L Z Z U P. Clue: a problem made to be solved.',
      hint: 'The word starts with P and contains two Zs.',
      explanation: 'Those letters rearrange into PUZZLE.',
      correct: 'PUZZLE',
    ),
    _WordItem(
      title: 'Not a Tree',
      prompt: 'Which word does not belong?',
      hint: 'Three of these names are trees.',
      explanation: 'Oak, pine, and cedar are trees. A sparrow is a bird.',
      options: ['Oak', 'Pine', 'Cedar', 'Sparrow'],
      correctIndex: 3,
    ),
    _WordItem(
      title: 'Not an Instrument',
      prompt: 'Which word does not belong?',
      hint: 'Three of these can be played in a band.',
      explanation: 'A violin, a drum, and a flute are instruments. A marble is not.',
      options: ['Violin', 'Drum', 'Flute', 'Marble'],
      correctIndex: 3,
    ),
    _WordItem(
      title: 'Not a Landform',
      prompt: 'Which word does not belong?',
      hint: 'Three of these are features of a landscape.',
      explanation: 'A river, a mountain, and a valley are landforms. A jacket is clothing.',
      options: ['River', 'Mountain', 'Jacket', 'Valley'],
      correctIndex: 2,
    ),
    _WordItem(
      title: 'Same as Brief',
      prompt: 'Which word is a synonym of brief?',
      hint: 'A synonym means nearly the same thing.',
      explanation: 'Brief and short both describe something that does not last long.',
      options: ['Lengthy', 'Short', 'Bitter', 'Wooden'],
      correctIndex: 1,
    ),
    _WordItem(
      title: 'Opposite of Scarce',
      prompt: 'Which word is an antonym of scarce?',
      hint: 'An antonym is an opposite.',
      explanation: 'Scarce means there is not enough. Plentiful means there is plenty.',
      options: ['Rare', 'Plentiful', 'Hidden', 'Tiny'],
      correctIndex: 1,
    ),
    _WordItem(
      title: 'Inside Bright',
      prompt:
          'Which word can be spelled using only letters from BRIGHT, without repeating a letter?',
      hint: 'Check each choice for a letter that BRIGHT does not contain.',
      explanation:
          'RIGHT uses R, I, G, H, and T, all found in BRIGHT. The other choices need extra letters.',
      options: ['Right', 'Light', 'Thing', 'Crowd'],
      correctIndex: 0,
    ),
    _WordItem(
      title: 'Not a Month',
      prompt: 'Which word does not belong?',
      hint: 'Three of these appear on a yearly calendar as months.',
      explanation: 'January, March, and July are months. Friday is a day of the week.',
      options: ['January', 'March', 'Friday', 'July'],
      correctIndex: 2,
    ),
    _WordItem(
      title: 'Around the Sun',
      prompt: 'Unscramble the letters R O B I T. Clue: a path a planet follows around a star.',
      hint: 'The word starts with O.',
      explanation: 'Those letters rearrange into ORBIT.',
      correct: 'ORBIT',
    ),
  ];

  return [
    for (var index = 0; index < items.length; index++)
      if (items[index].correct != null)
        TextPuzzle(
          level: 0,
          category: PuzzleCategory.word,
          difficulty: scaledDifficulty(index, items.length),
          title: items[index].title,
          prompt: items[index].prompt,
          hint: items[index].hint,
          explanation: items[index].explanation,
          correct: items[index].correct!,
        )
      else
        ChoicePuzzle(
          level: 0,
          category: PuzzleCategory.word,
          difficulty: scaledDifficulty(index, items.length),
          title: items[index].title,
          prompt: items[index].prompt,
          hint: items[index].hint,
          explanation: items[index].explanation,
          layout: ChoiceLayout.text,
          options: items[index].options!,
          correctIndex: items[index].correctIndex!,
        ),
  ];
}

class _WordItem {
  const _WordItem({
    required this.title,
    required this.prompt,
    required this.hint,
    required this.explanation,
    this.correct,
    this.options,
    this.correctIndex,
  });

  final String title;
  final String prompt;
  final String hint;
  final String explanation;
  final String? correct;
  final List<String>? options;
  final int? correctIndex;
}
