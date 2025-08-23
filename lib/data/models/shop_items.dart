import 'package:isar/isar.dart';

part 'shop_items.g.dart';

@collection
class ShopItem {

  Id id = Isar.autoIncrement;

  @Index()
  String? shopId;

  @Index()
  String shopItemId;

  @Index(unique: true,caseSensitive: false)
  String itemName;

  @Index(unique: true)
  String itemId;


  @Index(caseSensitive: false)
  String categoryName;

  @Index() 
  String categoryId;

  DateTime createdAt;
  DateTime? updatedAt;

  ShopItem({
    this.shopId,
    required this.shopItemId,
    required this.itemName,
    required this.itemId,
    required this.categoryName,
    required this.categoryId,
    required this.createdAt,
    this.updatedAt
  });
}
