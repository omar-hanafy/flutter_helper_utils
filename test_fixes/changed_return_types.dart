// manual-migration: return_of_invalid_type -- choose double or rounding for statistics and supply the intended null policy for text transforms.
import 'package:flutter_helper_utils/migrate_from_10.dart';

int average(List<int> values) => values.mean;

String mask(String? input) => input.mask();

String insert(String? input, int index, String value) =>
    input.insert(index, value);
