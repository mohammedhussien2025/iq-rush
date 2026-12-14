import '../../domain/models/puzzle.dart';
import 'difficulty.dart';

List<Puzzle> buildNumberPuzzles() {
  const items = <_NumberItem>[
    _NumberItem(
      title: 'Steady Steps',
      prompt: 'What number comes next? 4, 7, 10, 13, ?',
      hint: 'Find the gap between neighbors. It stays the same.',
      explanation: 'Each number is 3 more than the one before it. 13 + 3 = 16.',
      correct: 16,
    ),
    _NumberItem(
      title: 'Triple Leap',
      prompt: 'What number comes next? 2, 6, 18, 54, ?',
      hint: 'Each number is multiplied by the same amount.',
      explanation: 'Each number is the previous number times 3. 54 × 3 = 162.',
      correct: 162,
    ),
    _NumberItem(
      title: 'Growing Gaps',
      prompt: 'What number comes next? 5, 6, 8, 11, 15, ?',
      hint: 'The gaps themselves form a simple increasing run.',
      explanation:
          'The gaps are +1, +2, +3, +4, and then +5. 15 + 5 = 20.',
      correct: 20,
    ),
    _NumberItem(
      title: 'Pair Sums',
      prompt: 'What number comes next? 1, 1, 2, 3, 5, 8, ?',
      hint: 'Add the two numbers that sit just before the blank.',
      explanation: 'Each number is the sum of the two before it. 5 + 8 = 13.',
      correct: 13,
    ),
    _NumberItem(
      title: 'Divide by Three',
      prompt: 'What number comes next? 81, 27, 9, 3, ?',
      hint: 'Each step makes the number three times smaller.',
      explanation: 'Divide by 3 at every step. 3 ÷ 3 = 1.',
      correct: 1,
    ),
    _NumberItem(
      title: 'Percent Slice',
      prompt: 'What is 15 percent of 80?',
      hint: 'Ten percent of 80 is 8. Five percent is half of that.',
      explanation: '10 percent of 80 is 8, and 5 percent is 4. Together they make 12.',
      correct: 12,
    ),
    _NumberItem(
      title: 'Order of Operations',
      prompt:
          'Using standard precedence, where multiplication happens before subtraction, what is 7 × 8 − 9?',
      hint: 'Multiply first, then subtract.',
      explanation: '7 × 8 = 56, and 56 − 9 = 47.',
      correct: 47,
    ),
    _NumberItem(
      title: 'Same Price',
      prompt:
          'Three notebooks cost 27 coins. At the same price for each notebook, how many coins do five notebooks cost?',
      hint: 'Find the price of one notebook before you scale it up.',
      explanation: 'One notebook costs 27 ÷ 3 = 9 coins. Five notebooks cost 45 coins.',
      correct: 45,
    ),
    _NumberItem(
      title: 'Three Sum',
      prompt: 'What is 14 + 23 + 19?',
      hint: 'Add the first pair, then add the last number to that total.',
      explanation: '14 + 23 = 37, and 37 + 19 = 56.',
      correct: 56,
    ),
    _NumberItem(
      title: 'Square Line',
      prompt: 'What number comes next? 1, 4, 9, 16, 25, ?',
      hint: 'These are the squares of 1, 2, 3, 4, and 5.',
      explanation: 'The next square is 6 × 6 = 36.',
      correct: 36,
    ),
    _NumberItem(
      title: 'The Outsider',
      prompt:
          'Which number does not belong with the others? Every other number is divisible by 6.',
      hint: 'Test which number leaves a remainder when divided by 6.',
      explanation:
          '12, 18, 24, and 30 are multiples of 6. 35 is not, so 35 is the outsider.',
      options: ['12', '18', '24', '35', '30'],
      correctIndex: 3,
    ),
    _NumberItem(
      title: 'Powers of Two',
      prompt: 'What number comes next? 2, 4, 8, 16, 32, ?',
      hint: 'Each number is double the number before it.',
      explanation: '32 × 2 = 64.',
      correct: 64,
    ),
    _NumberItem(
      title: 'Hidden Addend',
      prompt: 'A number increased by 19 equals 46. What is the number?',
      hint: 'Subtract the amount that was added.',
      explanation: '46 − 19 = 27.',
      correct: 27,
    ),
    _NumberItem(
      title: 'Left to Right',
      prompt: 'Compute from left to right: 100 − 37 + 8.',
      hint: 'Subtract 37 from 100 before you add 8.',
      explanation: '100 − 37 = 63, and 63 + 8 = 71.',
      correct: 71,
    ),
    _NumberItem(
      title: 'Next Prime',
      prompt: 'What prime number comes next? 11, 13, 17, 19, ?',
      hint: 'Skip numbers that can be divided evenly by a smaller number greater than 1.',
      explanation:
          '20, 21, and 22 are not prime. The next prime after 19 is 23.',
      correct: 23,
    ),
    _NumberItem(
      title: 'Two Products',
      prompt:
          'Using standard precedence, where multiplication happens before subtraction, what is 9 × 9 − 8 × 7?',
      hint: 'Work out both products, then subtract.',
      explanation: '9 × 9 = 81 and 8 × 7 = 56. 81 − 56 = 25.',
      correct: 25,
    ),
    _NumberItem(
      title: 'Even Average',
      prompt: 'What is the average of 8, 12, 16, and 20?',
      hint: 'Add the four numbers, then divide by how many there are.',
      explanation: 'The sum is 56. 56 ÷ 4 = 14.',
      correct: 14,
    ),
  ];

  return [
    for (var index = 0; index < items.length; index++)
      if (items[index].options == null)
        NumericPuzzle(
          level: 0,
          category: PuzzleCategory.number,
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
          category: PuzzleCategory.number,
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

class _NumberItem {
  const _NumberItem({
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
  final int? correct;
  final List<String>? options;
  final int? correctIndex;
}
