// manual-migration: deprecated_member_use -- rename find manually on bounded type parameters and on computed or null-aware List tear-offs.
import 'package:flutter_helper_utils/migrate_from_10.dart';

bool before(DateTime? date) => date.isPresent;

DateTime calendarDay(DateTime date) => date.tomorrow;

DateTime Function(int) addDays(DateTime date) => date.addOrSubtractDays;

int? Function(bool Function(int)) findEven(List<int> values) => values.find;

List<int> copySwap(Iterable<int> values) => values.swap(0, 1);

bool blank(String? text) => text.isEmptyOrNull;

bool empty(List<int>? values) => values.isEmptyOrNull;

bool hasEntries(Map<String, int>? values) => values.isNotEmptyOrNull;

int? firstOnSet(Set<int> values) => values.find((v) => v.isEven);

int? firstOnNullable(Iterable<int>? values) => values?.find((v) => v.isEven);

String? rightToLeft(String? text) => text?.enforceRtlIn();

String quarter(DateTime date) => date.formatASyQQQ('en_US');

bool hasText(String text) => text.isNotEmptyOrNull;

DateTime previous(DateTime date) => date.yesterday;

List<int> makeList() => [2];

int? Function(bool Function(int)) computedTearOff() => makeList().find;

int? Function(bool Function(int))? nullableTearOff(List<int>? values) =>
    values?.find;

int? bounded<T extends Iterable<int>>(T values) => values.find((v) => v.isEven);
