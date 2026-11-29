---
title: DateTime Extension
---

# DateTime Extension

## tryToDateTime
Safely attempts to convert a string to a DateTime object. Returns null if the conversion fails.
```dart
String? dateStr = "2023-01-01";
print(dateStr.tryToDateTime);  // Output: DateTime object or null
```

## toDateTime
Converts a string to a DateTime object. Throws an exception if the conversion fails.
```dart
String dateStr = "2023-01-01";
print(dateStr.toDateTime);  // Output: DateTime object
```

## dateFormat
Returns a DateFormat object based on the string format provided.
```dart
String format = "yMd";
print(format.dateFormat);  // Output: DateFormat object
```

## toDateWithFormat
Converts a string to a DateTime object using a specific format.
```dart
String dateStr = "1-2-2023";
print(dateStr.toDateWithFormat("d-M-y"));  // Output: DateTime object
```

## tryToDateWithFormat
Safely attempts to convert a string to a DateTime object using a specific format. Returns null if the conversion fails.
```dart
String? dateStr = "1-2-2023";
print(dateStr.tryToDateWithFormat("d-M-y"));  // Output: DateTime object or null
```

## timestampToDate
Converts a timestamp string to a DateTime object.
```dart
String timestamp = "1635530400000";
print(timestamp.timestampToDate);  // Output: DateTime object
```

## toSmallMonthName and toFullMonthName
Convert an integer representing a month to its abbreviated or full name.
```dart
int month = 1;
print(month.toSmallMonthName);  // Output: "Jan"
print(month.toFullMonthName);  // Output: "January"
```

## toSmallDayName and toFullDayName
Convert an integer representing a day of the week to its abbreviated or full name.
```dart
int day = 1;
print(day.toSmallDayName);  // Output: "Mon"
print(day.toFullDayName);  // Output: "Monday"
```

## timestampToDate (numeric)
Converts a numeric timestamp to a DateTime object.
```dart
int timestamp = 1635530400000;
print(timestamp.timestampToDate);  // Output: DateTime object
```

## local
Returns a new DateTime object representing the local date and time.
```dart
DateTime? date = DateTime.utc(2023, 1, 1);
print(date.local);  // Output: DateTime object in local time
```

## toUtcIso
Returns an ISO-8601 string representation of the UTC date.
```dart
DateTime? date = DateTime.utc(2023, 1, 1);
print(date.toUtcIso);  // Output: "2023-01-01T00:00:00.000Z"
```

## isTomorrow, isToday and isYesterday

These predicates compare the receiver's calendar date with the system's
current local date. They return `false` for a null receiver. Use
`nextDay` and `previousDay` to get the neighbors of a particular date.

```dart
final today = DateTime.now().startOfDay;
print(today.nextDay.isTomorrow); // true
print(today.isToday); // true
print(today.previousDay.isYesterday); // true
```

## isFuture

Checks whether a moment is later than now. Returns `false` for null.

```dart
final date = DateTime.now().add(const Duration(hours: 1));
print(date.isFuture); // true
```

## isPast
Checks if the date is in the past.
```dart
DateTime date = DateTime.now().subtract(Duration(days: 1));
print(date.isPast);  // Output: true
```

## isInPastWeek
Checks if the date is within the last week.
```dart
DateTime date = DateTime.now().subtract(Duration(days: 3));
print(date.isInPastWeek);  // Output: true
```

## isInThisYear
Checks if the date is in the current year.
```dart
DateTime date = DateTime.now();
print(date.isInThisYear);  // Output: true
```

## firstDayOfMonth and lastDayOfMonth

The getters return the starts of the month's first and last calendar days in
the receiver's zone. Use `isSameDayAs` to test whether a date falls on one
of those days.

```dart
final date = DateTime.utc(2024, 2, 29, 9);
print(date.firstDayOfMonth.toIso8601String()); // 2024-02-01T00:00:00.000Z
print(date.isSameDayAs(date.lastDayOfMonth)); // true
```

## isLeapYear
Checks if the year of the date is a leap year.
```dart
DateTime date = DateTime(2024, 1, 1);
print(date.isLeapYear);  // Output: true
```

## format and tryFormat

Both methods take an `intl` pattern and an optional locale. `tryFormat`
returns null for a null receiver. Formatting errors still propagate.

```dart
final date = DateTime.utc(2023, 1, 1);
print(date.format('yyyy-MM-dd', 'en_US')); // 2023-01-01
DateTime? missing;
print(missing.tryFormat('yyyy-MM-dd', 'en_US')); // null
```

## passedDuration
Gets the duration that has passed since the date.
```dart
DateTime date = DateTime.now().subtract(Duration(days: 1));
print(date.passedDuration);  // Output: Duration object
```

## remainingDuration
Gets the duration remaining until the date.
```dart
DateTime date = DateTime.now().add(Duration(days: 1));
print(date.remainingDuration);  // Output: Duration object
```

## passedDays and remainingDays

These count calendar dates on either side of today. A 23- or 25-hour local
day still counts as one. For elapsed time use `passedDuration` or
`remainingDuration`.

```dart
final today = DateTime.now();
print(today.previousDay.passedDays); // 1
print(today.nextDay.remainingDays); // 1
```

## + (Addition)
Adds a Duration to the DateTime object.
```dart
DateTime date = DateTime.now();
Duration duration = Duration(days: 1);
print(date + duration);  // Output: DateTime object
```

## - (Subtraction)
Subtracts a Duration from the DateTime object.
```dart
DateTime date = DateTime.now();
Duration duration = Duration(days: 1);
print(date - duration);  // Output: DateTime object
```

## isSameYearAs through isSameMicrosecondAs

Each method compares calendar fields from the year through the named unit.
Use `isSameMonthAs`, `isSameDayAs`, `isSameHourAs`, `isSameMinuteAs`,
`isSameSecondAs` or `isSameMillisecondAs` for intermediate precisions.
Convert both dates to the same zone first if one is UTC and the other is local
and you want to compare fields in a common zone.

```dart
final start = DateTime.utc(2022, 6, 15, 12);
final end = DateTime.utc(2022, 6, 15, 13);
print(start.isSameDayAs(end)); // true
print(start.isSameHourAs(end)); // false
```

## startOfDay, startOfMonth, startOfYear
These getters return the start of the receiver's calendar day, month or year
in its own zone. A UTC input produces a UTC result.

```dart
final date = DateTime.utc(2022, 6, 15, 12, 30);
print(date.startOfDay.toIso8601String()); // 2022-06-15T00:00:00.000Z
```

## nextDay and previousDay

These getters move one calendar day from the receiver's date, keeping its
wall-clock time when that time exists. Their result depends on the supplied
date, so they also work for past or future schedules.

```dart
final appointment = DateTime.utc(2022, 6, 15, 9);
print(appointment.nextDay.toIso8601String()); // 2022-06-16T09:00:00.000Z
print(appointment.previousDay.toIso8601String()); // 2022-06-14T09:00:00.000Z
```

## addYears and addMonths

Use a negative offset or call `subtractYears` or `subtractMonths` to go
back. When the target month is shorter, the result uses its last day.

```dart
final leapDay = DateTime.utc(2024, 2, 29, 9);
print(leapDay.addYears(1).toIso8601String()); // 2025-02-28T09:00:00.000Z
print(leapDay.subtractMonths(2).toIso8601String()); // 2023-12-29T09:00:00.000Z
```

## min, max
Returns the earlier or later instant, comparing down to the microsecond.
```dart
DateTime dateTime1 = DateTime(2022, 6, 15);
DateTime dateTime2 = DateTime(2021, 6, 15);
print(dateTime1.min(dateTime2)); // Output: 2021-06-15 00:00:00.000
```

## addDays, addHours
Use `addDays` for calendar dates and `addHours` for elapsed time. In a
local zone that moves its clocks forward by an hour, the same time the next
day can be only 23 hours away. A skipped wall time moves forward by the
size of the clock change.
```dart
// With the host time zone set to America/New_York:
final noon = DateTime(2024, 3, 9, 12);
print(noon.addDays(1).hour); // 12
print(noon.addHours(24).hour); // 13
```
