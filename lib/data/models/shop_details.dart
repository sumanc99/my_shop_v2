import 'package:isar/isar.dart';

part 'shop_details.g.dart';

@collection
class ShopDetail {

  Id id = Isar.autoIncrement;

  @Index()
  String shopId;

  String shopType;

  @Index(unique: true, caseSensitive: false)
  String shopName;

  @Index(unique: true, caseSensitive: false)
  String shopAddress;

  DateTime createdAt;
  DateTime? updatedAt;


  ShopDetail({
    required this.shopId,
    required this.shopType,
    required this.shopName,
    required this.shopAddress,
    required this.createdAt,
    this.updatedAt
  });
}