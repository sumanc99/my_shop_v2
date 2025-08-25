String formatQuantity(double? value){

  if(value != null){

  final quantity = value == 0.5 ?"1/2": value == value.toInt()
        ? value.toInt().toString()
        : value.toString();
  return quantity;
  }
  
  return "0";
}


