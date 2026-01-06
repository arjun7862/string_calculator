class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) return 0;

    final parsedNumbers = _parseNumbers(numbers);

    return parsedNumbers.fold(0, (sum, n) => sum + n);
  }



  List<int> _parseNumbers(String input) {
    String delimiter = ',';
    String numbers = input;

    if (input.startsWith('//')) {
      final parts = input.split('\n');
      delimiter = parts.first.substring(2);
      numbers = parts.last;
    }

    return numbers
        .replaceAll('\n', delimiter)
        .split(delimiter)
        .map(int.parse)
        .toList();
  }
}
