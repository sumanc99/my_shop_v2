  import 'package:isar/isar.dart';

  part 'debtors.g.dart';

  @collection
  class Debtor{

    Id id = Isar.autoIncrement;

    @Index(unique: true)
    String debtorId;
    
    @Index(caseSensitive: false)
    String debtorName;

    @Index(unique: true)
    String phone;
    
    DateTime createdAt;
    DateTime? updatedAt;

    Debtor({
      required this.debtorId,
      required this.debtorName,
      required this.phone,
      required this.createdAt,
      this.updatedAt
    });

  }