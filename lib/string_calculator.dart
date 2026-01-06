class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) return 0;

    final values = numbers.split(',').map(int.parse);

    return values.reduce((sum, n) => sum + n);
  }
}
