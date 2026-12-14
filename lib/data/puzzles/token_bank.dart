import 'dart:math';

import '../../domain/models/puzzle.dart';

({List<TokenSpec> options, int correctIndex}) shuffledTokenChoices(
  TokenSpec correct,
  int salt,
) {
  final options = <TokenSpec>[correct];
  var step = 1;
  while (options.length < 4 && step < 40) {
    final candidate = TokenSpec(
      TokenShape.values[(correct.shape.index + step) % TokenShape.values.length],
      (correct.color + step) % tokenColorNames.length,
      (correct.rotationTurns + (step % 3)) % 4,
    );
    if (!options.contains(candidate)) options.add(candidate);
    step++;
  }
  final shuffled = List<TokenSpec>.of(options)..shuffle(Random(salt));
  return (options: shuffled, correctIndex: shuffled.indexOf(correct));
}

List<String> labelsFor(List<TokenSpec> tokens) {
  return tokens.map(describeToken).toList(growable: false);
}
