import 'package:string_calculator/string_calculator.dart';
import 'package:test/test.dart';

void main() {
  test('returns 0 for empty string', () {
    final calculator = StringCalculator();

    final result = calculator.add('');

    expect(result, equals(0));
  });
}
