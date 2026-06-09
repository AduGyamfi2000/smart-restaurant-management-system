import 'package:intl/intl.dart';

/// Centralised value formatting helpers.
class Formatters {
  const Formatters._();

  static final NumberFormat _currency = NumberFormat.currency(
    locale: 'en_GH',
    symbol: 'GH\u20B5 ',
    decimalDigits: 2,
  );

  static final DateFormat _date = DateFormat('d MMM yyyy');
  static final DateFormat _dateTime = DateFormat('d MMM yyyy, h:mm a');
  static final DateFormat _time = DateFormat('h:mm a');

  /// Formats an amount in Ghana Cedis, e.g. `GH₵ 55.00`.
  static String money(num amount) => _currency.format(amount);

  static String date(DateTime value) => _date.format(value);

  static String dateTime(DateTime value) => _dateTime.format(value);

  static String time(DateTime value) => _time.format(value);
}
