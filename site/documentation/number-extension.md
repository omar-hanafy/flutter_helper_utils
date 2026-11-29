---
title: Number Extension
---

# Number Extension

## Integer statistics

On an `Iterable<int>`, `mean`, `median`, `variance` and
`standardDeviation` return `double`. Variance and standard deviation use
the population. If an integer is required, choose how to round the result.

```dart
final samples = <int>[1, 2];
print(samples.mean); // 1.5
print(samples.median); // 1.5
print(samples.variance); // 0.25
print(samples.standardDeviation); // 0.5
```

## Integer arithmetic with zero and negative inputs

`bitCount` and `primeFactors` work on the magnitude of a negative integer.
`lcm` returns zero when either operand is zero. For bases greater than one,
`isPowerOf` returns false for a nonpositive receiver. For bases of one or
less, it returns true only when the receiver equals the base.

```dart
print((-5).bitCount()); // 2
print((-12).primeFactors()); // [2, 2, 3]
print(0.lcm(0)); // 0
print(0.isPowerOf(2)); // false
```

## `isSuccessCode`

Checks for a value from 200 inclusive to 300 exclusive. A null status returns false.

```dart
print(204.isSuccessCode); // true
print(300.isSuccessCode); // false
```

## `toHttpStatusMessage`

Returns the status message as a string. Unknown codes also produce
`'Not Found'`, so use `isNotFoundError` when testing specifically for 404.

```dart
print(200.toHttpStatusMessage); // OK
print(404.toHttpStatusMessage); // Not Found
print(404.isNotFoundError); // true
print(999.isNotFoundError); // false
```

## `tryToInt`

Safely converts a nullable number to an integer.

```dart
final integer = someNum?.tryToInt();  
```

## `tryToDouble`

Safely converts a nullable number to a double.

```dart
final doubleValue = someNum?.tryToDouble();  
```

## `percentage`

Calculates the percentage this number represents out of a total.

```dart
final perc = someNum?.percentage(100);  // Calculates percentage
```

## `isNegative` & `isPositive`

Both predicates return false for null. A nullable `num` with the value
`-0.0` is negative, matching the SDK getter on a non-null number.

```dart
bool negative(num? value) => value.isNegative;
print(negative(-0.0)); // true
print(negative(null)); // false
print(3.isPositive); // true
```

## `isZeroOrNull`

Checks if the number is zero or null.

```dart
final zeroOrNull = someNum?.isZeroOrNull;  // true or false
```

## `asBool`

The re-exported `BoolParsingX.asBool` getter returns true for positive
numbers and false for zero, negative numbers and null.

```dart
bool truthy(num? value) => value.asBool;
print(truthy(null)); // false
print(truthy(2)); // true
```

## `isZero`

Checks if the number is zero.

```dart
final bool zero = someNum.isZero;  // true or false
```

## `numberOfDigits`

Returns the number of digits in the number.

```dart
final digits = someNum.numberOfDigits;  // Returns count of digits
```

## `removeTrailingZero`

Removes trailing zeros from the number when converted to a string.

```dart
final str = someNum.removeTrailingZero; // "12" for 12.00, "12.34" for 12.34
```

## `roundToFiftyOrHundred`

Rounds the number up to the nearest fifty or hundred.

```dart
final rounded = someNum.roundToFiftyOrHundred; // 150 for 123, 200 for 190
```

## `roundToTenth`

Rounds the number up to the nearest tenth.

```dart
final rounded = someNum.roundToTenth; // 20 for 18, 30 for 26
```

## `tenth`

Returns one-tenth of the number.

```dart
final part = someNum.tenth; // 2 for 20, 1.2 for 12
```

## `fourth`

Returns one-fourth of the number.

```dart
final part = someNum.fourth; // 5 for 20, 3 for 12
```

## `third`

Returns one-third of the number.

```dart
final part = someNum.third; // 6.666... for 20, 4 for 12
```

## `half`

Returns half of the number.

```dart
final part = someNum.half; // 10 for 20, 6 for 12
```

## `asGreeks`

Formats large magnitudes with suffixes such as `K`, `M` and `B`, keeping
the sign.

```dart
print(1500000.asGreeks()); // 1.5M
print((-2500000000).asGreeks()); // -2.5B
```

## `delay`

Utility to delay code execution or callback for a number of seconds.

```dart
await someNum.delay();  // Delays for 'someNum' seconds
```

## `daysDelay`

Utility to delay code execution or callback for a number of days.

```dart
await someNum.daysDelay;  // Delays for 'someNum' days
```

## `hoursDelay`

Utility to delay code execution or callback for a number of hours.

```dart
await someNum.hoursDelay;  // Delays for 'someNum' hours
```

## `minDelay`

Utility to delay code execution or callback for a number of minutes.

```dart
await someNum.minDelay;  // Delays for 'someNum' minutes
```

## `secDelay`

Utility to delay code execution or callback for a number of seconds.

```dart
await someNum.secDelay;  // Delays for 'someNum' seconds
```

## `millisecondsDelay`

Utility to delay code execution or callback for a number of milliseconds.

```dart
await someNum.millisecondsDelay;  // Delays for 'someNum' milliseconds
```

## `asMilliseconds`, `asSeconds`, `asMinutes`, `asHours`, `asDays`

Utilities to convert the number into a Duration object for various time units.

```dart
final ms = someNum.asMilliseconds; // Converts to Duration in milliseconds
final sec = someNum.asSeconds; // Converts to Duration in seconds
final min = someNum.asMinutes; // Converts to Duration in minutes
final hr = someNum.asHours; // Converts to Duration in hours
final days = someNum.asDays; // Converts to Duration in days
```

## `until`

Utility to generate a sequence of numbers from this number to the specified end number.

```dart
final sequence = someNum.until(10);  // [someNum, someNum+1, ..., 9]
```

## `inRangeOf(min, max)`

Clamps the number within the given range.

- `min`: Minimum allowed value.
- `max`: Maximum allowed value.

Throws Exception if either `min` or `max` is null.
Throws ArgumentError if `min` is greater than `max`.

```dart
var num = 5;
print(num.inRangeOf(1, 10)); // Output: 5
```

## `absolute`

Returns the absolute value of the number.

```dart
var num = -5;
print(num.absolute); // Output: 5
```

## `doubled`

Doubles the value of the number.

```dart
var num = 5;
print(num.doubled); // Output: 10
```

## `tripled`

Triples the value of the number.

```dart
var num = 5;
print(num.tripled); // Output: 15
```

## `quadrupled`

Quadruples the value of the number.

```dart
var num = 5;
print(num.quadrupled); // Output: 20
```

## `squared`

Squares the value of the number.

```dart
var num = 5;
print(num.squared); // Output: 25
```
