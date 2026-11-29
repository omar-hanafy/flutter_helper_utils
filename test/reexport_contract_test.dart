import 'package:flutter_helper_utils/flutter_helper_utils.dart' as helpers;
import 'package:flutter_test/flutter_test.dart'
    show expect, isNull, isTrue, test;

void main() {
  test('integer samples keep fractional means', () {
    final double mean = [1, 2].mean;
    expect(mean, 1.5);
  });

  test('the start of a UTC calendar day stays UTC', () {
    final start = DateTime.utc(2028, 2, 29, 23, 45).startOfDay;
    expect(start.isUtc, isTrue);
    expect(start, DateTime.utc(2028, 2, 29));
  });

  test('string transforms count the suffix and preserve missing text', () {
    final labels = <String?>['Documents', null];
    expect(labels.first.truncate(5), 'Do...');
    expect(labels.last.isBlank, isTrue);
    expect(labels.last.mask(), isNull);
  });

  test('swapped returns a copy and List.swap edits the source', () {
    final items = ['first', 'last'];
    final copy = items.swapped(0, 1);
    expect(copy, ['last', 'first']);
    expect(items, ['first', 'last']);

    items.swap(0, 1);
    expect(items, copy);
  });

  test('converted map values work with Flutter color sugar', () {
    const primary = 0xff224466;
    const accent = 0xff993322;
    final values = helpers.Convert.toList<String>({
      'primary': primary,
      'accent': accent,
    });
    expect(values, [primary.toString(), accent.toString()]);
    expect(helpers.Convert.toInt(values.first).color.toARGB32(), primary);
  });
}
