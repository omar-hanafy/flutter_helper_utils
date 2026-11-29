// These tests exercise the public aliases available during migration.
// ignore_for_file: deprecated_member_use_from_same_package

import 'package:flutter_helper_utils/flutter_helper_utils.dart'
    show DHUNullableSetExtensions, FlutterHelperUtilsLegacyFind;
import 'package:flutter_test/flutter_test.dart' show expect, isNull, test;

void main() {
  test(
    'a restricted import keeps explicit and implicit nullable set checks',
    () {
      bool isEmpty(Set<int>? values) => values.isEmptyOrNull;
      bool hasValues(Set<int>? values) =>
          DHUNullableSetExtensions<int>(values).isNotEmptyOrNull;

      expect(isEmpty(null), true);
      expect(isEmpty({}), true);
      expect(isEmpty({1}), false);
      expect(hasValues(null), false);
      expect(hasValues({}), false);
      expect(hasValues({1}), true);
    },
  );

  test('find returns the first match and keeps its tear-off signature', () {
    final Iterable<int> values = [1, 2, 4];
    final int? Function(bool Function(int)) find = values.find;
    final visited = <int>[];
    expect(
      find((value) {
        visited.add(value);
        return value.isEven;
      }),
      2,
    );
    expect(visited, [1, 2]);
    expect(find((value) => value > 4), isNull);
  });
}
