// manual-migration: deprecated_member_use -- update both the show combinator and explicit references to DHUCollectionsExtensionsNS.
import 'package:flutter_helper_utils/flutter_helper_utils.dart'
    as old
    show DHUNullableSetExtensions;
import 'package:flutter_helper_utils/flutter_helper_utils.dart'
    as both
    show DHUCollectionsExtensionsNS, DHUNullableSetExtensions;
import 'package:flutter_helper_utils/flutter_helper_utils.dart'
    as rest
    hide DHUNullableSetExtensions;

bool legacy(Set<int>? values) =>
    old.DHUNullableSetExtensions<int>(values).isNotEmptyOrNull;

bool mixed(Set<int>? values) =>
    both.DHUNullableSetExtensions(values).isEmptyOrNull;

int first(Iterable<int>? values) =>
    both.DHUCollectionsExtensionsNS(values).firstOrDefault(7);

int? last(Iterable<int>? values) =>
    rest.DHUCollectionsExtensionsNS(values).lastOrDefault(7);
