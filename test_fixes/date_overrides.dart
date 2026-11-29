import 'package:flutter_helper_utils/migrate_from_10.dart' as f;

List<bool> comparisons(DateTime a, DateTime b) => [
  f.DHUDateExtensions(a).isAtSameYearAs(b),
  f.DHUDateExtensions(a).isAtSameMonthAs(b),
  f.DHUDateExtensions(a).isAtSameDayAs(b),
  f.DHUDateExtensions(a).isAtSameHourAs(b),
  f.DHUDateExtensions(a).isAtSameMinuteAs(b),
  f.DHUDateExtensions(a).isAtSameSecondAs(b),
  f.DHUDateExtensions(a).isAtSameMillisecondAs(b),
  f.DHUDateExtensions(a).isAtSameMicrosecondAs(b),
];

List<DateTime> offsets(DateTime a) => [
  f.DHUDateExtensions(a).addOrSubtractYears(-1),
  f.DHUDateExtensions(a).addOrSubtractMonths(-1),
  f.DHUDateExtensions(a).addOrSubtractDays(-1),
  f.DHUDateExtensions(a).addOrSubtractMinutes(-1),
  f.DHUDateExtensions(a).addOrSubtractSeconds(-1),
  f.DHUDateExtensions(a).addOrSubtractMilliseconds(-1),
  f.DHUDateExtensions(a).addOrSubtractMicroseconds(-1),
  f.DHUDateExtensions(a).tomorrow,
  f.DHUDateExtensions(a).yesterday,
];

bool future(DateTime? date) => f.DHUNullableDateExtensions(date).isPresent;

String quarter(DateTime date) =>
    f.DHUDateFormatExtension(date).formatASyQQQ('en_US');

bool Function(DateTime) compareDay(DateTime a) =>
    f.DHUDateExtensions(a).isAtSameDayAs;
