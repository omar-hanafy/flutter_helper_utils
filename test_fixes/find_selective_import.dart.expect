// manual-migration: undefined_method, undefined_getter, undefined_extension_method -- show IterableExtension and use firstWhereOrNull on the iterable.
import 'package:flutter_helper_utils/flutter_helper_utils.dart'
    show DHUCollectionsExtensions;

int? firstEven(Iterable<int> values) => values.find((v) => v.isEven);

int? Function(bool Function(int)) find(Iterable<int> values) => values.find;

int? explicit(List<int> values) =>
    DHUCollectionsExtensions(values).find((v) => v.isEven);
