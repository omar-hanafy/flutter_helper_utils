// manual-migration: deprecated_member_use -- keep application-owned members; rename the package's explicit override separately.
import 'package:flutter_helper_utils/flutter_helper_utils.dart' as helpers;

import 'app_extensions.dart' as app;

DateTime applicationDay(DateTime date) => app.DHUDateExtensions(date).tomorrow;

bool applicationComparison(DateTime a, DateTime b) =>
    app.DHUDateExtensions(a).isAtSameDayAs(b);

bool applicationSet(Set<int>? values) =>
    app.DHUNullableSetExtensions(values).isEmptyOrNull;

int? applicationFind(Iterable<int> values) =>
    app.LocalFind(values).find((v) => v.isEven);

DateTime packageDay(DateTime date) => helpers.DHUDateExtensions(date).tomorrow;
