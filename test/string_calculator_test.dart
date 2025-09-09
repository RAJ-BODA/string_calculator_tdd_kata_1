import 'package:test/test.dart';
import 'package:string_calculator/string_calculator.dart';

void main() {
  final calc = StringCalculator();
  test('returns 0 for empty string', () {
    expect(calc.add(''), equals(0));
  });
}