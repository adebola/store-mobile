import 'package:flutter_test/flutter_test.dart';
import 'package:store_mobile/core/api/app_failure.dart';

void main() {
  group('AppFailure', () {
    test('toString returns the message', () {
      const failure = NetworkFailure();
      expect(failure.toString(), 'No network connection.');
    });

    test('ValidationFailure carries field errors', () {
      const failure = ValidationFailure(
        'Invalid',
        fieldErrors: {'email': 'required'},
      );
      expect(failure.fieldErrors['email'], 'required');
    });
  });
}
