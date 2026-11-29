// manual-migration: unchecked_use_of_nullable_value, undefined_getter, undefined_extension_getter -- use isBlank or isNotBlank on this StringChecksExtensions import.
import 'package:flutter_helper_utils/flutter_helper_utils.dart'
    show StringChecksExtensions;

bool nullable(String? text) => text.isEmptyOrNull;

bool nonNullable(String text) => text.isNotEmptyOrNull;

bool canonical(String? text) => text.isBlank;

bool explicit(String? text) => StringChecksExtensions(text).isEmptyOrNull;
