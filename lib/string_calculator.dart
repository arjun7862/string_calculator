import 'exceptions/negative_number_exception.dart';

class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) return 0;

    final parsedNumbers = _parseNumbers(numbers);
    _validateNoNegativeNumbers(parsedNumbers);

    return parsedNumbers.fold(0, (sum, n) => sum + n);
  }

  void _validateNoNegativeNumbers(List<int> numbers) {
    final negatives = numbers.where((n) => n < 0).toList();
    if (negatives.isNotEmpty) {
      throw NegativeNumberException(negatives);
    }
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
