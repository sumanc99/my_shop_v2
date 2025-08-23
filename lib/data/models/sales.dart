import 'package:isar/isar.dart';

part 'sales.g.dart';

@Collection()
class Sale {
 
  Id id = Isar.autoIncrement;

  //identifier for the sale done at the shop at a specific time
  @Index()
  String saleId;

  // identifier for the item sold
  @Index()
  String itemId;

  // name of the item sold
  @Index(caseSensitive: false)
  String itemName;
  
  // label of the item sold, e.g., size, color, etc.
  @Index(caseSensitive: false)
  String label;

  // quantity of the item sold
  double quantity;

  // unit price of the item sold
  @Index()
  double unitPrice;

  // total amount for the sale
  @Index()
  double totalAmount;

  // type of sale, e.g., cash, credit, etc.
  @Index(caseSensitive: false)
  String saleType;

  // type of unit sold, e.g., pack or piece.
  @Index(caseSensitive: false)
  String unitType;

  // date and time when the sale was created
  @Index()
  DateTime createdAt;
  // date and time when the sale was last updated
  DateTime? updatedAt;
  // status of item if return
  @Index(caseSensitive: false)
  String? returnStatus;

  @Index()
  double? discount;

   Sale({
    required this.saleId,

    required this.itemId,

    required this.itemName,

    required this.label,

    required this.quantity,

    required this.unitPrice,

    required this.totalAmount,

    required this.saleType,

    required this.unitType,

    required this.createdAt,

    this.updatedAt,
    this.returnStatus,
    this.discount,
  });
}