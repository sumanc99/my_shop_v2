import 'package:isar/isar.dart';

part 'inventory.g.dart';

@collection
class Inventory {
  Id id = Isar.autoIncrement;

  @Index()
  String itemId;

  @Index(caseSensitive:false )
  String label;
  
  @Index(caseSensitive:false )
  String itemName;

  double? packCount;
  double? packPrice;
  double? piecesCount;
  double? piecePrice;

  @Index(caseSensitive:false )
  String categoryName;


  DateTime createdAt;
  DateTime? updatedAt;


  Inventory({
    required this.itemId,
    required this.label,
    required this.itemName,
    this.packCount,
    this.packPrice,
    this.piecesCount,
    this.piecePrice,
    required this.categoryName,
    required this.createdAt,
    this.updatedAt,
  });
}