// manual-migration: deprecated_member_use -- hide the new owners or select the application extensions explicitly to preserve legacy lookup.
import 'package:flutter_helper_utils/flutter_helper_utils.dart'
    hide DHUCollectionsExtensions, StringChecksExtensions;

import 'app_extensions.dart' show AppFallbacks;

(int?, bool, int) lookup(
  Iterable<int> values,
  String? text,
  Predicate<int> test,
) => (values.find(test), text.isEmptyOrNull, values.orEmpty().first);

(int?, bool, int) explicitLookup(
  Iterable<int> values,
  String? text,
  Predicate<int> test,
) => (
  AppFallbacks(values).find(test),
  AppFallbacks(text).isEmptyOrNull,
  AppFallbacks(values).orEmpty().first,
);
