  import 'package:isar/isar.dart';

  part 'business_types.g.dart';

  @collection
  class BusinessType {

    Id id = Isar.autoIncrement;

    @Index(unique: true)
    String businessId;
    
    @Index(unique: true,caseSensitive: false)
    String businessName;

    DateTime createdAt;
    DateTime? updatedAt;

    BusinessType({
      required this.businessId,
      required this.businessName,
      required this.createdAt,
      this.updatedAt
    });

  }