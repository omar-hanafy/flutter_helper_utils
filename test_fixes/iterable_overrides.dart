import 'package:flutter_helper_utils/migrate_from_10.dart';

List<int> swapped(Iterable<int> items, int i, int j) =>
    DHUCollectionsExtensions<int>(items).swap(i, j);

List<int> Function(int, int) swapper(Iterable<int> items) =>
    DHUCollectionsExtensions<int>(items).swap;

void swapInPlace(List<int> items, int i, int j) => items.swap(i, j);
