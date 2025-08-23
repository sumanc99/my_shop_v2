import 'package:isar/isar.dart';

part 'item_variation.g.dart';

@collection
class ItemVariation {

  Id id = Isar.autoIncrement;

  @Index()
  String itemId;

  @Index(caseSensitive: false)
  String itemName;

  @Index()
  String label;

  @Index(caseSensitive: false)
  String categoryName;

  DateTime createdAt;
  DateTime? updatedAt;

  ItemVariation({
    required this.itemId,
    required this.itemName,
    required this.label,
    required this.categoryName,
    required this.createdAt,
    this.updatedAt
  });

}