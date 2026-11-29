import 'package:flutter_helper_utils/flutter_helper_utils.dart'
    hide DHUDateExtensions, DHUCollectionsExtensions;

import 'app_extensions.dart' show DHUDateExtensions, LocalFind;

DateTime applicationDay(DateTime date) => date.tomorrow;

int? applicationFind(Iterable<int> values) => values.find((v) => v.isEven);

bool packageMember(String? text) => text.isBlank;
