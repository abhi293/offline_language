import 'package:flutter_test/flutter_test.dart';
import 'package:offline_translator/core/result/app_error.dart';
import 'package:offline_translator/core/result/result.dart';

void main() {
  test('maps successful values', () {
    const result = Result.ok(2);

    expect((result.map((value) => value * 2) as Ok<int>).value, 4);
  });

  test('preserves errors while mapping', () {
    const error = AppError(code: AppErrorCode.missingModel, message: 'missing');
    const result = Result<int>.err(error);

    expect((result.map((value) => value * 2) as Err<int>).error, error);
  });
}
