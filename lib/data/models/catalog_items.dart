import 'package:isar/isar.dart';

part 'catalog_items.g.dart';

@collection
class CatalogItem {

  Id id = Isar.autoIncrement;

  @Index(unique:true)
  String itemId;

  @Index(unique:true, caseSensitive: false)
  String itemName;

  @Index()
  String itemType;

  @Index()
  String categoryId;

  @Index(caseSensitive: false)
  String categoryName;

  @Index()
  String businessId;


  DateTime createdAt;
  DateTime? updatedAt;

  CatalogItem({
    required this.itemId,
    required this.itemName,
    required this.itemType,
    required this.categoryId,
    required this.businessId,
    required this.createdAt,
    required this.categoryName,
    this.updatedAt
  });
}

