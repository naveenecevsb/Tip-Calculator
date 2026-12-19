import 'package:flutter_test/flutter_test.dart';
import 'package:tip_calculator_app/main.dart';

void main() {
  test('1000 bill, 10 percent, 4 people gives 275.00 per person', () {
    const calc = TipCalculator(bill: 1000, tipPercent: 10, people: 4);
    expect(calc.tip.toStringAsFixed(2), '100.00');
    expect(calc.total.toStringAsFixed(2), '1100.00');
    expect(calc.perPerson.toStringAsFixed(2), '275.00');
  });

  test('empty bill gives all zeros', () {
    const calc = TipCalculator(bill: 0, tipPercent: 15, people: 2);
    expect(calc.total.toStringAsFixed(2), '0.00');
    expect(calc.perPerson.toStringAsFixed(2), '0.00');
  });

  test('0 percent tip leaves the bill unchanged', () {
    const calc = TipCalculator(bill: 500, tipPercent: 0, people: 1);
    expect(calc.tip.toStringAsFixed(2), '0.00');
    expect(calc.perPerson.toStringAsFixed(2), '500.00');
  });

  test('people below 1 never divides by zero', () {
    const calc = TipCalculator(bill: 200, tipPercent: 10, people: 0);
    expect(calc.perPerson.toStringAsFixed(2), '220.00');
  });
}
