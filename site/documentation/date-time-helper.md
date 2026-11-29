---
title: DateTime Helper
---

# DateTime Helper

## `isSameHourAs` and `isSameDayAs`

Compare the calendar fields of two dates. If one is local and the other
is UTC, first convert both to the zone you want to compare.

```dart
final first = DateTime.utc(2024, 3, 1, 9, 45);
final second = DateTime.utc(2024, 3, 1, 10, 15);
print(first.isSameHourAs(second)); // false
print(first.isSameDayAs(second)); // true
```

## `isSameWeekAs`

The calendar week starts on Monday and ends on Sunday.

```dart
final sunday = DateTime.utc(2024, 3, 3);
print(sunday.isSameWeekAs(sunday.previousDay)); // true
print(sunday.isSameWeekAs(sunday.nextDay)); // false
```

## `daysDifferenceTo`

Returns the absolute number of calendar days between the dates. Two
moments just minutes apart can fall on different dates.

```dart
final late = DateTime.utc(2024, 2, 28, 23, 59);
final early = DateTime.utc(2024, 2, 29, 0, 1);
print(late.daysDifferenceTo(early)); // 1
print(early.daysDifferenceTo(late)); // 1
```

## `daysUpTo`

Iterate from the receiver in calendar-day steps. The first value is the
receiver and iteration stops before the end instant. An end at or before
the receiver gives an empty iterable.

```dart
final start = DateTime.utc(2024, 2, 28, 9);
final end = DateTime.utc(2024, 3, 1, 9);
print(start.daysUpTo(end).map((date) => date.day).toList()); // [28, 29]
print(start.daysUpTo(start).isEmpty); // true
```

For adjacent dates, month boundaries and elapsed-time arithmetic, see the
[DateTime extension](/documentation/date-time-extension).
