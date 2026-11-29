import 'package:flutter_helper_utils/migrate_from_10.dart' as helpers;

bool implicit(Set<int>? values) => values.isEmptyOrNull;

bool explicit(Set<int>? values) =>
    helpers.DHUNullableSetExtensions<int>(values).isNotEmptyOrNull;
