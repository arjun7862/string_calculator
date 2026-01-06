import 'package:string_calculator/string_calculator.dart';
import 'package:test/test.dart';

void main() {
  test('returns 0 for empty string', () {
    final calculator = StringCalculator();

    final result = calculator.add('');

    expect(result, equals(0));
  });

  test('returns sum of two comma separated numbers', () {
    final calculator = StringCalculator();

    final result = calculator.add('1,5');

    expect(result, equals(6));
  });

  test('supports new line as delimiter', () {
    final calculator = StringCalculator();

    final result = calculator.add('1\n2,3');

    expect(result, equals(6));
  });

  test('throws exception for negative numbers', () {
    final calculator = StringCalculator();

    expect(
          () => calculator.add('1,-2,3,-5'),
      throwsA(
        predicate((e) =>
        e is Exception &&
            e.toString().contains('-2,-5')),
      ),
    );
  });

  test('ignores numbers greater than 1000', () {
    final calculator = StringCalculator();

    final result = calculator.add('2,1001');

    expect(result, equals(2));
  });

  test('supports delimiter of any length', () {
    final calculator = StringCalculator();

    final result = calculator.add('//[***]\n1***2***3');

    expect(result, equals(6));
  });

  test('supports multiple delimiters', () {
    final calculator = StringCalculator();

    final result = calculator.add('//[*][%]\n1*2%3');

    expect(result, equals(6));
  });

  test('supports multiple delimiters with length greater than one', () {
    final calculator = StringCalculator();

    final result = calculator.add('//[***][%%]\n1***2%%3');

    expect(result, equals(6));
  });


}
