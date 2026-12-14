import '../../domain/models/puzzle.dart';
import 'difficulty.dart';

List<Puzzle> buildLogicPuzzles() {
  const items = <_Mcq>[
    _Mcq(
      title: 'Feather Rule',
      prompt:
          'All sparrows are birds. All birds have feathers. Which statement must be true?',
      hint: 'Follow the chain from sparrows to birds, then to feathers.',
      explanation:
          'Every sparrow is a bird, and every bird has feathers, so every sparrow has feathers.',
      options: [
        'All sparrows have feathers',
        'All feathered animals are sparrows',
        'Some birds are not animals',
        'Sparrows have no feathers',
      ],
      correctIndex: 0,
    ),
    _Mcq(
      title: 'Shut Gate',
      prompt:
          'If the lantern is lit, then the gate is open. The gate is shut. What must be true?',
      hint: 'If the result did not happen, the stated cause did not happen either.',
      explanation:
          'A lit lantern would mean the gate is open. The gate is shut, so the lantern is not lit.',
      options: [
        'The lantern is lit',
        'The lantern is not lit',
        'The gate is open',
        'The lantern has no oil',
      ],
      correctIndex: 1,
    ),
    _Mcq(
      title: 'Finish Order',
      prompt:
          'Mia finished before Noah. Noah finished before Priya. Who finished first?',
      hint: 'Line them up from earliest finish to latest finish.',
      explanation: 'Mia is before Noah, and Noah is before Priya, so Mia finished first.',
      options: ['Noah', 'Priya', 'Mia', 'They tied'],
      correctIndex: 2,
    ),
    _Mcq(
      title: 'House Row',
      prompt:
          'Four houses stand in a row. The red house is first. The blue house is immediately left of the green house. The yellow house is not beside the red house. What color is the third house?',
      hint: 'Keep the blue house and the green house together, and keep yellow away from red.',
      explanation:
          'The only order is red, blue, green, yellow. The third house is green.',
      options: ['Red', 'Yellow', 'Blue', 'Green'],
      correctIndex: 3,
    ),
    _Mcq(
      title: 'Daily Training',
      prompt:
          'Every champion trains every day. Sam trains every day. Which conclusion is certain?',
      hint: 'The rule says champions train. It does not say that only champions train.',
      explanation:
          'Daily training is required for champions, but other people can train too. Sam might be a champion, and the facts do not settle it.',
      options: [
        'Sam is a champion',
        'Sam is not a champion',
        'Sam might be a champion, but it is not certain',
        'Champions never train',
      ],
      correctIndex: 2,
    ),
    _Mcq(
      title: 'Prize Boxes',
      prompt:
          'Three boxes have one sign each, and exactly one sign is true. Box 1 says "The prize is in this box." Box 2 says "The prize is not in this box." Box 3 says "The prize is not in box 1." The prize is in one box. Which box has it?',
      hint: 'Try each box and keep the case where only one sign is true.',
      explanation:
          'A prize in box 2 makes the third sign true and the first two signs false. The other boxes make two signs true.',
      options: ['Box 1', 'Box 2', 'Box 3', 'None of them'],
      correctIndex: 1,
    ),
    _Mcq(
      title: "Three O'Clock",
      prompt: 'At 3:00, what angle is formed by the hour and minute hands?',
      hint: 'Each hour mark is 30 degrees apart. Count the marks from 12 to 3.',
      explanation:
          'The minute hand is on 12 and the hour hand is on 3. That is 3 times 30 degrees, which is 90 degrees.',
      options: ['45 degrees', '90 degrees', '120 degrees', '180 degrees'],
      correctIndex: 1,
    ),
    _Mcq(
      title: 'Red Zibs',
      prompt: 'All Zibs are Lops. No Lops are red. Can a Zib be red?',
      hint: 'A Zib is always a Lop, so the color rule applies to it.',
      explanation: 'Every Zib is a Lop, and no Lop is red, so no Zib can be red.',
      options: ['Yes', 'No', 'Only on Tuesdays', 'Only if it is also a Lop'],
      correctIndex: 1,
    ),
    _Mcq(
      title: 'Even Codes',
      prompt:
          'A code uses two different digits. The first digit is even, and even digits include 0. The second digit is 5. How many such codes are there?',
      hint: 'List the even digits. Remove any digit that matches the second digit.',
      explanation:
          'The even digits are 0, 2, 4, 6, and 8. None of them is 5, so the five codes are 05, 25, 45, 65, and 85.',
      options: ['4', '5', '9', '10'],
      correctIndex: 1,
    ),
    _Mcq(
      title: 'Same-Day Journey',
      prompt:
          'A journey starts at 12:00 and ends at 3:40 on the same day. How long is the journey?',
      hint: 'Count from noon to 3:00, then add the remaining minutes.',
      explanation: 'From 12:00 to 3:00 is 3 hours, and 40 more minutes makes 3 hours 40 minutes.',
      options: [
        '3 hours 20 minutes',
        '3 hours 40 minutes',
        '4 hours 40 minutes',
        '2 hours 40 minutes',
      ],
      correctIndex: 1,
    ),
    _Mcq(
      title: 'Both Knaves',
      prompt:
          'Each of two people is either a knight, who always tells the truth, or a knave, who always lies. The first person says, "We are both knaves." What is the first person?',
      hint: 'Ask whether a truth-teller could make that claim.',
      explanation:
          'A knight would be saying something false, which a knight cannot do. The speaker is therefore a knave.',
      options: ['A knight', 'A knave', 'Either role', 'Neither role exists'],
      correctIndex: 1,
    ),
    _Mcq(
      title: 'Brush Users',
      prompt:
          'Some artists are painters. All painters use brushes. Which conclusion must be true?',
      hint: 'Follow only the artists who are also painters.',
      explanation:
          'Those artists who are painters must use brushes, so some artists use brushes. The facts do not cover every artist.',
      options: [
        'All artists use brushes',
        'Some artists use brushes',
        'No artists use brushes',
        'Everyone who uses a brush is an artist',
      ],
      correctIndex: 1,
    ),
    _Mcq(
      title: 'Seat One',
      prompt:
          'Four seats are numbered 1 to 4 from left to right. Ana sits somewhere left of Bo. Bo sits immediately left of Chen. Dana sits in seat 4. Who sits in seat 1?',
      hint: 'Dana takes the last seat, so find the only neighboring pair left for Bo and Chen.',
      explanation:
          'Bo and Chen must occupy seats 2 and 3. Ana is left of Bo, so Ana sits in seat 1.',
      options: ['Ana', 'Bo', 'Chen', 'Dana'],
      correctIndex: 0,
    ),
    _Mcq(
      title: 'Doubling Fee',
      prompt:
          'A late fee starts at 1 coin on day 1 and doubles every day. What is the fee on day 6?',
      hint: 'Start at 1 and double the fee five times to move from day 1 to day 6.',
      explanation: 'The fees are 1, 2, 4, 8, 16, and 32. Day 6 is 32 coins.',
      options: ['16 coins', '32 coins', '64 coins', '12 coins'],
      correctIndex: 1,
    ),
    _Mcq(
      title: 'Down Switch',
      prompt:
          'Exactly one of three switches controls the light. You are told that the working switch is the only switch in the down position. Switch A is up, switch B is down, and switch C is up. Which switch controls the light?',
      hint: 'Find the switch whose position is different from the other two.',
      explanation: 'Only switch B is down, so switch B controls the light.',
      options: ['Switch A', 'Switch B', 'Switch C', 'None of them'],
      correctIndex: 1,
    ),
    _Mcq(
      title: 'Blue Stone',
      prompt:
          'Every safe path is marked with a blue stone. This path has no blue stone. What must be true?',
      hint: 'Turn the rule around: a path without the mark cannot be safe.',
      explanation:
          'If the path were safe, it would have a blue stone. It has none, so it is not safe.',
      options: [
        'The path is safe',
        'The path is not safe',
        'The path has a red stone',
        'Every path is safe',
      ],
      correctIndex: 1,
    ),
    _Mcq(
      title: 'Second Class',
      prompt:
          'Class starts at 9:15 and lasts 50 minutes. After a 10-minute break, a second class also lasts 50 minutes. When does the second class end?',
      hint: 'Add 50 minutes, then 10 minutes, then 50 minutes to 9:15.',
      explanation:
          'The first class ends at 10:05. The break ends at 10:15, and the second class ends at 11:05.',
      options: ['10:55', '11:05', '11:15', '10:45'],
      correctIndex: 1,
    ),
  ];

  return [
    for (var index = 0; index < items.length; index++)
      ChoicePuzzle(
        level: 0,
        category: PuzzleCategory.logic,
        difficulty: scaledDifficulty(index, items.length),
        title: items[index].title,
        prompt: items[index].prompt,
        hint: items[index].hint,
        explanation: items[index].explanation,
        layout: ChoiceLayout.text,
        options: items[index].options,
        correctIndex: items[index].correctIndex,
      ),
  ];
}

class _Mcq {
  const _Mcq({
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
