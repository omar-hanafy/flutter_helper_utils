import 'package:dart_helper_utils/dart_helper_utils.dart'
    show DHUCollectionsExtensionsNS, IterableExtension, Predicate;

/// The nullable set checks exported before version 11.
///
/// Use [DHUCollectionsExtensionsNS] for both sets and other iterables.
@Deprecated('Use DHUCollectionsExtensionsNS.')
extension DHUNullableSetExtensions<E> on Set<E>? {
  /// Whether this set is null or empty.
  bool get isEmptyOrNull => DHUCollectionsExtensionsNS<E>(this).isEmptyOrNull;

  /// Whether this set contains any elements.
  bool get isNotEmptyOrNull =>
      DHUCollectionsExtensionsNS<E>(this).isNotEmptyOrNull;
}

/// Compatibility with the iterable search method exported before version 11.
extension FlutterHelperUtilsLegacyFind<E> on Iterable<E> {
  /// Returns the first element that matches [predicate], or null if none do.
  @Deprecated('Use firstWhereOrNull.')
  E? find(Predicate<E> predicate) => firstWhereOrNull(predicate);
}
