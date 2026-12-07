import 'package:intl/intl.dart';

final _naira =
    NumberFormat.currency(locale: 'en_US', symbol: '₦', decimalDigits: 0);

String naira(num value) => _naira.format(value);