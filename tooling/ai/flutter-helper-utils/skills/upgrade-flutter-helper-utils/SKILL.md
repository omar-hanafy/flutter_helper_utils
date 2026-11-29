---
name: upgrade-flutter-helper-utils
description: Use when upgrading flutter_helper_utils or assessing an upgrade from v7 through v11, including the Dart helper and stringo changes exposed by the main import in v11.
---

# Upgrade flutter_helper_utils across versions

Version-aware audit. Determine the CURRENT resolved version first, apply
only the hops that cross it, and verify with the project's own tests.

## Step 1: Detect versions

```bash
rg -n 'flutter_helper_utils:' pubspec.yaml
flutter pub deps --style=compact | rg '^- (flutter_helper_utils|dart_helper_utils|stringo) '
```

If the resolved version already equals the target: report "no migration
needed" and stop (do not invent work).

## Hop table (apply in order, oldest first)

| From | To | Size | What changes |
|---|---|---|---|
| 7.x | 8.0 | medium | `SingleAxisWrap` extracted to the `single_axis_wrap` package (param renames: `preferredDirection` to `primaryDirection`, `MainAxisAlignment` to `WrapAlignment`, per-axis params collapsed - table in the repo's `migration_guides.md`); dart_helper_utils jumped to v5 (Object conversion helpers removed, `addOrRemoveYears` to `addOrSubtractYears`) |
| 8.0-8.4 | 8.5 | small | `TypedListView.itemBuilder` became `(context, index, item)`; `headerBuilder`/`footerBuilder` became `header`/`footer` widget slots; new `spacing`, `emptyBuilder`, `showScrollbar`, `onEndReached`, `itemKeyBuilder` |
| 8.x | 9.x | LARGE | use the dedicated migrate-flutter-helper-utils-v8-to-v9 skill (notifier extraction, color `add*` to `set*`, navigation renames, `dataWhen` to `when`, dart_helper_utils v6 cascade) |
| 9.0 | 9.1 | none | additive: `scrollCacheExtent` (`ScrollCacheExtent.pixels`/`.viewport`); numeric `cacheExtent` deprecated but still works |
| 9.1 | 9.2 | none | additive: `popPage`/`forcePopPage`; `maybePopPage` deprecated (use `popPage`) |
| 9.x | 10.x | LARGE | use migrate-flutter-helper-utils-v9-to-v10 for Material package type identities, theme/scaffold ancestors, carousel controllers, and SDK/dependency floors |
| 10.x | 11.x | major | The main library re-exports `dart_helper_utils ^7.0.1` and `stringo` 3.x. Follow the v11 steps below for changed types, values and extension names. |

Shortcut when crossing several majors: pre-8.5 `TypedListView` call sites
can be rewritten once, directly to the current signature. Versions below
7.x predate the repo's migration guides - diff against the pub.dev
CHANGELOG (`https://pub.dev/packages/flutter_helper_utils/changelog`) and
treat every "Breaking" bullet as its own hop.

## Step 2: Execute

1. Update the pubspec constraint; `flutter pub get` (or
   `flutter pub upgrade flutter_helper_utils`).
2. Work through ONLY the hops crossed, oldest first, using the hop table
   and the migration guidance for each major hop.
3. `flutter analyze` and run the full test suite; compare failures against
   the pre-upgrade baseline (record it first).

## From 10.x to 11.x

Set `flutter_helper_utils: ^11.0.0` and update any direct dependency constraints
that exclude `dart_helper_utils ^7.0.1`, `stringo ^3.0.0`, or
`convert_object ^1.1.2`. The Dart 3.13.5 and Flutter 3.47.7 minimums carry
over from 10.0.0. Apps using only `sugar.dart` share these dependency
requirements. The renamed Dart extensions come through the main import.

1. Run `flutter pub get`. This wrapper's bulk renames are opt-in. In a file with an
   unrestricted main import, check the declaration of each name you want to
   migrate. If these members belong to the package, temporarily replace the
   import URI with `package:flutter_helper_utils/migrate_from_10.dart`.
   Preserve any `as` prefix. Run `dart fix --dry-run path/to/file.dart`,
   then `dart fix --apply path/to/file.dart` if the preview matches the
   intended changes. Review the diff and switch back to the original URI.
   For `show`/`hide` imports or same-named application extensions,
   migrate manually. A direct `dart_helper_utils` import can independently
   enable upstream bulk fixes on the same names. When that file also uses a
   different extension with matching names, scope bulk fixes to other files,
   even after the package calls are migrated. If the regular Flutter barrel
   provides all needed symbols, remove the direct upstream import. Rename
   remaining deprecated tear-offs, null-aware calls and bounded generic
   receivers by hand. The
   renames include
   `isAtSame*As` to `isSame*As`, `addOrSubtract*` to `add*`, receiver
   `tomorrow`/`yesterday` to `nextDay`/`previousDay`, `isPresent` to
   `isFuture`, `formatASyQQQ` to `formatAsyQQQ`, and `enforceRtlIn` to
   `enforceRtl`. On `String?` use `isBlank`/`isNotBlank`. Keep
   `isEmptyOrNull`/`isNotEmptyOrNull` on collections. An iterable's
   copying `swap` becomes `swapped`. A list's in-place `swap` keeps its name.
2. The main library keeps ordinary iterable `find` calls working through
   the deprecated `FlutterHelperUtilsLegacyFind.find` method and retains
   the two getters on the deprecated `DHUNullableSetExtensions`.
   Migrate `items.find(test)` to `items.firstWhereOrNull(test)`. For
   `DHUCollectionsExtensions(items).find(test)`, make the same change by
   hand. A narrow `show DHUCollectionsExtensions` must include
   `IterableExtension` for `firstWhereOrNull`. Use
   `DHUCollectionsExtensionsNS` for the nullable set getters and for an
   explicit `orEmpty()` formerly called on `DHUCollectionsExtensions`.
   Check import and re-export lists so `StringChecksExtensions` is visible
   for string blank checks and `BoolParsingX` for numeric `asBool`. Drop
   the explicit old extension overrides to call `date.copyWith(...)`,
   `n.gcd(m)`, `n.isNegative` and `n.asBool` on their receivers. The SDK
   GCD is nonnegative, and its sign check treats `-0.0` as negative.
   If the app hid `DHUCollectionsExtensions` for its own `find` or
   `orEmpty()`, also hide `FlutterHelperUtilsLegacyFind` or
   `DHUCollectionsExtensionsNS`, respectively. If it hid
   `StringChecksExtensions` to provide its own blank aliases, also hide
   `DHUNullSafeStringExtensions`. An explicit app extension override is an
   alternative when other members from the new owner are needed. On nullable
   iterable receivers, `orEmpty()` can also take precedence over an app
   fallback on `Object?` with an unrestricted import. Hide
   `DHUCollectionsExtensionsNS` or explicitly call the app fallback.
3. Inspect callers that assign `Iterable<int>` statistics to `int`. The mean,
   median, variance and standard deviation now return `double`.
   `[1, 2].mean` is `1.5`. Keep the fraction or choose rounding at the
   point that needs an integer. A zero operand makes `lcm` zero.
   `primeFactors` and `bitCount` operate on the magnitude of a negative number.
4. Check scheduling code in a time zone with a daylight-saving transition.
   Calendar boundaries keep UTC inputs in UTC. `addDays(1)` keeps local wall
   time when it exists, while `add(const Duration(days: 1))` advances exactly
   24 hours. Day counts follow calendar dates, rounding follows the receiver's
   wall clock, and every field of `httpDateFormat` comes from UTC.
5. Review the strings your app displays or validates. `mask` and `insert`
   return `String?`. To preserve insertion into a possibly null string as
   into an empty one, use `Stringo.insert(text ?? '', index, value)`.
   `truncate` counts the suffix in the limit, `toCharArray()` uses Unicode
   code points, `slugify` collapses mixed separators, and `toWords` skips
   empty words. Use `isWord` or `isExcel` to accept both Office formats.
   A nullable receiver gets the same `isValidPhoneNumber` as a non-null
   string. To reproduce the old nullable check, require a non-null string
   of 9 to 16 UTF-16 code units matching `patternValidPhoneNumber`.
6. `Debouncer.executionHistory` holds `DebouncerExecutionRecord` objects.
   Use fields such as `record.success`, or `record.toMap()` for logging.
   Migrate uses of `DebouncerState.props` and code that extends or implements
   `TimeUtils` or `NumbersHelper`. Exercise multiple listeners if the app
   uses `bufferCount` or `rateLimit` on a broadcast stream. Each listener
   now has its own state. If the old lockfile resolved `convert_object` below
   1.1.2, check `Convert.toList<String>(map)`, which converts each map value.
   Pass `[map]` to convert the whole map as one element.

Run `flutter analyze` and the affected tests after each migration. For more
examples through the Flutter import, see the
[v11 migration guide](https://github.com/omar-hanafy/flutter_helper_utils/blob/main/migration_guides.md#version-1100).

## Failure handling

- Solver conflict: 10.x needs Flutter `>=3.47.7`, Dart `>=3.13.5`,
  `material_ui ^1.6.0`, `dart_helper_utils ^6.1.0`, and `intl ^0.20.3`.
  Declare `material_ui` directly if you import it.
- For the historical 9.x hop: 9.x needs Dart SDK `>=3.11.0`, Flutter `>=3.41.0`, and
  `dart_helper_utils ^6`; a direct dependency pinning `dart_helper_utils <6`
  (or an old SDK) blocks resolution.
- Undefined members that are NOT flutter_helper_utils names: the
  dart_helper_utils cascade (v5 in the v8 hop, v6 in the v9 hop) renamed
  Dart-side utilities - see that package's own migration guides/skills.
- For a target newer than 11.0.0, check the package changelog for later
  entries and apply any additional migration instructions.
