import 'package:flutter_test/flutter_test.dart';

import '../lib/calculator.dart';

void main() {
  //GIVEN //WHEN //THEN

  group("calculator test", () {
    test("GIVEN two numbers WHEN adding, THEN returns sum", () {
      final calculator = Calculator();
      int result = calculator.add(10, 5);
      expect(result, 15);
    });
  });
}
