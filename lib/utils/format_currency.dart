  import 'package:intl/intl.dart';

String formatNumber(double number) {
    return NumberFormat.currency(locale: "en_NG", symbol: "₦", decimalDigits: 0).format(number);
}


