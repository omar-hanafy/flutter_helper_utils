import 'package:flutter_helper_utils/migrate_from_10.dart';

List<bool> comparisons(DateTime a, DateTime b) => [
  a.isAtSameYearAs(b),
  a.isAtSameMonthAs(b),
  a.isAtSameDayAs(b),
  a.isAtSameHourAs(b),
  a.isAtSameMinuteAs(b),
  a.isAtSameSecondAs(b),
  a.isAtSameMillisecondAs(b),
  a.isAtSameMicrosecondAs(b),
];

List<DateTime> offsets(DateTime a) => [
  a.addOrSubtractYears(-1),
  a.addOrSubtractMonths(-1),
  a.addOrSubtractDays(-1),
  a.addOrSubtractMinutes(-1),
  a.addOrSubtractSeconds(-1),
  a.addOrSubtractMilliseconds(-1),
  a.addOrSubtractMicroseconds(-1),
  a.tomorrow,
  a.yesterday,
];

bool future(DateTime? date) => date.isPresent;

String quarter(DateTime date) => date.formatASyQQQ('en_US');

bool Function(DateTime) compareDay(DateTime a) => a.isAtSameDayAs;
