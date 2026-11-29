// manual-migration: ambiguous_extension_member_access, unchecked_use_of_nullable_value -- also hide FlutterHelperUtilsLegacyFind and DHUNullSafeStringExtensions to preserve the application extensions.
import 'package:flutter_helper_utils/flutter_helper_utils.dart'
    hide DHUCollectionsExtensions, StringChecksExtensions;

import 'app_extensions.dart' show AppBlankChecks, AppIterableFind;

(int?, bool) lookup(Iterable<int> values, String? text, Predicate<int> test) =>
    (values.find(test), text.isEmptyOrNull);

(int?, bool) explicitLookup(
  Iterable<int> values,
  String? text,
  Predicate<int> test,
) => (AppIterableFind(values).find(test), AppBlankChecks(text).isEmptyOrNull);
