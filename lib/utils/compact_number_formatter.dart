  import 'package:intl/intl.dart';


String compactNumber(double value){

  final formatter = NumberFormat.compact();

  final result = formatter.format(value); // 👉 "20K"

  return result;

}