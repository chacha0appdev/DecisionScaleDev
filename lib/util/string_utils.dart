import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class StringUtils {
  /// DateTimeをローケル毎の日付文字列に変換する
  static String getDateText(BuildContext context, DateTime dateTime) {
    var local = Localizations.localeOf(context).toString();
    return DateFormat.yMd(local).format(dateTime);
  }

  /// DateTimeをローケル毎の月／日の文字列に変換する
  static String getMDDateText(BuildContext context, DateTime dateTime) {
    var local = Localizations.localeOf(context).toString();
    return DateFormat.Md(local).format(dateTime);
  }

  /// DateTimeをローケル毎の日付文字列に変換する
  static String getDateTimeText(BuildContext context, DateTime dateTime) {
    var local = Localizations.localeOf(context).toString();
    return '${DateFormat.yMd(local).format(dateTime)} ${DateFormat.Hms(local).format(dateTime)}';
  }
}
