import 'package:isar/isar.dart';

part 'category.g.dart';

@collection
class Category{

  Id id = Isar.autoIncrement;

  @Index(unique: true)
  String categoryId;

  @Index(caseSensitive: false)
  String categoryName;

  @Index()
  String businessId;

  DateTime createdAt;
  DateTime? updatedAt;

  Category({
    required this.categoryId,
    required this.categoryName,
    required this.businessId,
    required this.createdAt,
    this.updatedAt
  });

}