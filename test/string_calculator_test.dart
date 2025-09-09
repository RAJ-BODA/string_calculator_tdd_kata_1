import 'package:test/test.dart';
import 'package:string_calculator/string_calculator.dart';

void main() {
  group('StringCalculator.add', () {
    final calc = StringCalculator();

    test('returns 0 for empty string', () {
      expect(calc.add(''), equals(0));
    });

    test('returns the number for a single value', () {
      expect(calc.add('1'), equals(1));
    });

    test('sums two comma-separated numbers', () {
      expect(calc.add('1,5'), equals(6));
    });

    test('sums any amount of numbers', () {
      expect(calc.add('1,2,3,4,5'), equals(15));
    });

    test('handles newlines between numbers', () {
      expect(calc.add('1\n2,3'), equals(6));
    });

    test('supports custom delimiter with header', () {
      expect(calc.add('//;\n1;2'), equals(3));
    });

    test('throws exception for negative numbers and lists them', () {
      expect(
          () => calc.add('1,-2,3,-5'),
          throwsA(predicate((e) =>
              e.toString().contains('negative numbers not allowed -2,-5'))));
    });

    test('ignores numbers greater than 1000', () {
      expect(calc.add('2,1001'), equals(2));
    });

    test('supports delimiters of any length', () {
      expect(calc.add('//[***]\n1***2***3'), equals(6));
    });

    test('supports multiple delimiters', () {
      expect(calc.add('//[*][%]\n1*2%3'), equals(6));
    });

    test('supports multiple delimiters longer than one char', () {
      expect(calc.add('//[**][%%]\n1**2%%3'), equals(6));
    });
  });
}
