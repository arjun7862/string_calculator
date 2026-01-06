import 'exceptions/negative_number_exception.dart';


class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) return 0;

    final parsedNumbers = _extractNumbers(numbers);
    _validateNoNegativeNumbers(parsedNumbers);

    return parsedNumbers
        .where((n) => n <= 1000)
        .fold(0, (sum, n) => sum + n);
  }

  List<int> _extractNumbers(String input) {
    final delimiters = <String>[',', '\n'];
    var numbersPart = input;

    if (input.startsWith('//')) {
      final splitInput = input.split('\n');
      delimiters
        ..clear()
        ..addAll(_parseCustomDelimiters(splitInput.first));
      numbersPart = splitInput.last;
    }

    final normalized = _normalizeDelimiters(numbersPart, delimiters);

    return normalized
        .split(',')
        .where((value) => value.isNotEmpty)
        .map(int.parse)
        .toList();
  }

  List<String> _parseCustomDelimiters(String delimiterSection) {
    final delimiters = <String>[];

    final matches = RegExp(r'\[(.*?)\]').allMatches(delimiterSection);
    for (final match in matches) {
      delimiters.add(match.group(1)!);
    }

    return delimiters.isEmpty
        ? [delimiterSection.substring(2)]
        : delimiters;
  }

  String _normalizeDelimiters(String input, List<String> delimiters) {
    var normalized = input;

    for (final delimiter in delimiters) {
      normalized = normalized.replaceAll(delimiter, ',');
    }

    return normalized;
  }

  void _validateNoNegativeNumbers(List<int> numbers) {
    final negatives = numbers.where((n) => n < 0).toList();

    if (negatives.isNotEmpty) {
      throw NegativeNumberException(negatives);
    }
  }
}
