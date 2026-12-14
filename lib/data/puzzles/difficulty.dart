int scaledDifficulty(int index, int count) {
  if (count <= 1) return 1;
  return 1 + (4 * index) ~/ (count - 1);
}
