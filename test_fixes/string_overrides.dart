import 'package:flutter_helper_utils/migrate_from_10.dart';

String rtl(String text) => DHUBidiStringExtensions(text).enforceRtlIn();

bool blank(String? text) => StringChecksExtensions(text).isEmptyOrNull;

bool hasText(String? text) => StringChecksExtensions(text).isNotEmptyOrNull;
