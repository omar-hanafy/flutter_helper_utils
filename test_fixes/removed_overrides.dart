// manual-migration: undefined_extension_method, undefined_extension_getter -- use the SDK or the replacement collection extension on the receiver.
import 'package:flutter_helper_utils/migrate_from_10.dart';

DateTime copy(DateTime value) => DHUDateExtensions(value).copyWith(isUtc: true);

int divisor(int a, int b) => DHUIntExtensions(a).gcd(b);

bool sign(num value) => DHUNumExtensions(value).isNegative;

bool truth(num? value) => DHUNullSafeNumExtensions(value).asBool;

int? findExplicitly(Iterable<int> values) =>
    DHUCollectionsExtensions<int>(values).find((v) => v.isEven);

Iterable<int> explicitOrEmpty(Iterable<int> values) =>
    DHUCollectionsExtensions<int>(values).orEmpty();

Iterable<int> implicitOrEmpty(Iterable<int> values) => values.orEmpty();
