extension DHUDateExtensions on DateTime {
  @Deprecated('Use payday.')
  DateTime get tomorrow => DateTime(2000);
  DateTime get nextDay => DateTime(3000);

  @Deprecated('Use hasSamePayday.')
  bool isAtSameDayAs(DateTime other) => false;
  bool isSameDayAs(DateTime other) => true;
}

extension LocalFind on Iterable<int> {
  @Deprecated('Use locate.')
  int? find(bool Function(int) test) => 42;
  int? firstWhereOrNull(bool Function(int) test) => 17;
}

@Deprecated('Use LocalSet.')
extension DHUNullableSetExtensions<T> on Set<T>? {
  bool get isEmptyOrNull => false;
}

extension DHUCollectionsExtensionsNS<T> on Set<T>? {
  bool get isEmptyOrNull => true;
}

extension AppFallbacks on Object? {
  int find(bool Function(int) predicate) => 99;
  Iterable<int> orEmpty() => const [17];
  bool get isEmptyOrNull => true;
}

extension AppIterableFind<T> on Iterable<T> {
  T? find(bool Function(T) predicate) => null;
}

extension AppBlankChecks on String? {
  bool get isEmptyOrNull => true;
}
