
import 'package:flutter/material.dart';

import 'domain/models/puzzle.dart';
import 'presentation/widgets/puzzle_token.dart';
import 'state/game_controller.dart';

class PuzzleScreen extends StatefulWidget {
  const PuzzleScreen({
    super.key,
    required this.controller,
    required this.level,
  });

  final GameController controller;
  final int level;

  @override
  State<PuzzleScreen> createState() => _PuzzleScreenState();
}

class _PuzzleScreenState extends State<PuzzleScreen> {
  int? selectedAnswer;

  final TextEditingController numericAnswerController =
      TextEditingController();

  bool usedHint = false;
  bool showHint = false;
  bool submitting = false;
  SolveResult? result;

  static const purple = Color(0xFF8B7CFF);
  static const panel = Color(0xFF151D32);

  Puzzle get puzzle => widget.controller.puzzleByLevel(widget.level);

  @override
  Widget build(BuildContext context) {
    final current = puzzle;

    // NUMERIC PUZZLES
    if (current is NumericPuzzle) {
      final solved = result?.correct == true;

      return Scaffold(
        appBar: AppBar(
          title: Text('LEVEL ${widget.level}'),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  current.category.name.toUpperCase(),
                  style: const TextStyle(
                    color: purple,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 15),
                Text(
                  current.title,
                  style: const TextStyle(
                    fontSize: 27,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 25),
                Text(
                  current.prompt,
                  style: const TextStyle(fontSize: 19),
                ),
                const SizedBox(height: 25),
                TextField(
                  controller: numericAnswerController,
                  onChanged: (_) => setState(() {}),
                  enabled: !solved && !submitting,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: 'Enter your answer',
                    filled: true,
                    fillColor: panel,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                OutlinedButton(
                  onPressed: solved
                      ? null
                      : () => setState(() => showHint = !showHint),
                  child: const Text('SHOW HINT'),
                ),
                if (showHint) Text(current.hint),
                if (result != null) ...[
                  const SizedBox(height: 20),
                  Text(
                    solved ? 'CORRECT!' : 'NOT QUITE!',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(current.explanation),
                ],
                const SizedBox(height: 25),
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: FilledButton(
                    onPressed: submitting
                        ? null
                        : solved
                            ? () {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => PuzzleScreen(
                                      controller: widget.controller,
                                      level: widget.level + 1,
                                    ),
                                  ),
                                );
                              }
                            : numericAnswerController.text.trim().isEmpty
                                ? null
                                : _checkAnswer,
                    child: submitting
                        ? const CircularProgressIndicator()
                        : Text(solved ? 'NEXT LEVEL' : 'CHECK ANSWER'),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    // OTHER UNSUPPORTED PUZZLES
    if (current is! ChoicePuzzle) {
      return Scaffold(
        appBar: AppBar(
          title: Text('LEVEL ${widget.level}'),
        ),
        body: const Center(
          child: Text('This puzzle type is coming soon.'),
        ),
      );
    }

    final solved = result?.correct == true;

    // CHOICE AND PATTERN PUZZLES
    return Scaffold(
      appBar: AppBar(
        title: Text('LEVEL ${widget.level}'),
        backgroundColor: Colors.transparent,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 18),
            child: Center(
              child: Row(
                children: [
                  const Icon(
                    Icons.monetization_on,
                    color: Color(0xFFFFC857),
                  ),
                  const SizedBox(width: 5),
                  Text('${widget.controller.progress.coins}'),
                ],
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: LinearProgressIndicator(
                  value: widget.level / widget.controller.campaign.length,
                  minHeight: 7,
                  backgroundColor: panel,
                  color: purple,
                ),
              ),
              const SizedBox(height: 28),

              Text(
                current.category.name.toUpperCase(),
                style: const TextStyle(
                  color: purple,
                  letterSpacing: 2,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),

              Text(
                current.title,
                style: const TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 20),

              // QUESTION CONTAINER
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: panel,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: Colors.white10),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      current.prompt,
                      style: const TextStyle(
                        fontSize: 18,
                        height: 1.6,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    // PATTERN QUESTION SHAPES
                    if (current.layout == ChoiceLayout.pattern) ...[
                      const SizedBox(height: 22),
                      Center(
                        child: Wrap(
                          alignment: WrapAlignment.center,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          spacing: 10,
                          runSpacing: 10,
                          children: [
                            ...current.leadTokens.map(
                              (token) => PuzzleToken(
                                token: token,
                                size: 44,
                              ),
                            ),
                            Container(
                              width: 44,
                              height: 44,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: const Color(0xFFFFC857),
                                  width: 2,
                                ),
                              ),
                              child: const Text(
                                '?',
                                style: TextStyle(
                                  fontSize: 25,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFFFFC857),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                'CHOOSE YOUR ANSWER',
                style: TextStyle(
                  fontSize: 13,
                  letterSpacing: 1.5,
                  fontWeight: FontWeight.bold,
                  color: Colors.white70,
                ),
              ),
              const SizedBox(height: 14),

              // ANSWER OPTIONS
              ...List.generate(current.options.length, (index) {
                final isSelected = selectedAnswer == index;
                final isCorrect =
                    solved && index == current.correctIndex;

                return Padding(
                  padding: const EdgeInsets.only(bottom: 11),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: solved || submitting
                        ? null
                        : () => setState(() => selectedAnswer = index),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(17),
                      decoration: BoxDecoration(
                        color: isCorrect
                            ? const Color(0xFF164D45)
                            : isSelected
                                ? purple.withValues(alpha: 0.18)
                                : panel,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isCorrect
                              ? const Color(0xFF5DE0B1)
                              : isSelected
                                  ? purple
                                  : Colors.white10,
                          width: isSelected || isCorrect ? 1.5 : 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 30,
                            height: 30,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: isSelected || isCorrect
                                  ? purple
                                  : Colors.white10,
                            ),
                            child: Text(
                              String.fromCharCode(65 + index),
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(width: 13),

                          Expanded(
                            child: current.layout == ChoiceLayout.pattern
                                ? Center(
                                    child: PuzzleToken(
                                      token: current.optionTokens[index],
                                      size: 48,
                                    ),
                                  )
                                : Text(
                                    current.options[index],
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                          ),

                          if (isCorrect)
                            const Icon(
                              Icons.check_circle,
                              color: Color(0xFF5DE0B1),
                            ),
                        ],
                      ),
                    ),
                  ),
                );
              }),

              const SizedBox(height: 10),

              // HINT BUTTON
              OutlinedButton.icon(
                onPressed: solved
                    ? null
                    : () {
                        setState(() {
                          usedHint = true;
                          showHint = !showHint;
                        });
                      },
                icon: const Icon(Icons.lightbulb_outline),
                label: const Text('SHOW HINT'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFFFFC857),
                  minimumSize: const Size(double.infinity, 48),
                ),
              ),

              if (showHint) ...[
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF332B20),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(current.hint),
                ),
              ],

              // RESULT
              if (result != null) ...[
                const SizedBox(height: 18),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(17),
                  decoration: BoxDecoration(
                    color: solved
                        ? const Color(0xFF164D45)
                        : const Color(0xFF542C37),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        solved ? 'CORRECT!' : 'NOT QUITE!',
                        style: const TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(current.explanation),
                      if (solved)
                        Padding(
                          padding: const EdgeInsets.only(top: 10),
                          child: Text(
                            result!.alreadyCleared
                                ? 'This level was already completed.'
                                : '+${result!.coinsAwarded} coins earned!',
                            style: const TextStyle(
                              color: Color(0xFFFFD36A),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],

              const SizedBox(height: 22),

              // CHECK ANSWER / NEXT LEVEL
              SizedBox(
                width: double.infinity,
                height: 55,
                child: FilledButton(
                  onPressed: submitting
                      ? null
                      : solved
                          ? () {
                              if (widget.level >=
                                  widget.controller.campaign.length) {
                                Navigator.pop(context);
                              } else {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => PuzzleScreen(
                                      controller: widget.controller,
                                      level: widget.level + 1,
                                    ),
                                  ),
                                );
                              }
                            }
                          : selectedAnswer == null
                              ? null
                              : _checkAnswer,
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFFFFD36A),
                    foregroundColor: const Color(0xFF211B43),
                    disabledBackgroundColor: Colors.white12,
                  ),
                  child: submitting
                      ? const CircularProgressIndicator()
                      : Text(
                          solved
                              ? widget.level >=
                                      widget.controller.campaign.length
                                  ? 'FINISH'
                                  : 'NEXT LEVEL'
                              : 'CHECK ANSWER',
                          style: const TextStyle(
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1,
                          ),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    numericAnswerController.dispose();
    super.dispose();
  }

  Future<void> _checkAnswer() async {
    final currentPuzzle = puzzle;
    late final String rawAnswer;

    if (currentPuzzle is ChoicePuzzle) {
      if (selectedAnswer == null) return;
      rawAnswer = '$selectedAnswer';
    } else if (currentPuzzle is NumericPuzzle) {
      rawAnswer = numericAnswerController.text.trim();
      if (rawAnswer.isEmpty) return;
    } else {
      return;
    }

    setState(() => submitting = true);

    try {
      final answer = await widget.controller.submitCampaign(
        puzzle: puzzle,
        rawAnswer: rawAnswer,
        usedHint: usedHint,
      );

      if (!mounted) return;

      setState(() {
        result = answer;
        submitting = false;
      });
    } catch (error) {
      if (!mounted) return;

      setState(() => submitting = false);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Could not check answer: $error'),
        ),
      );
    }
  }
}
