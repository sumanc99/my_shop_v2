  import 'package:isar/isar.dart';

  part 'debts.g.dart';

  @collection
  class Debt{

    Id id = Isar.autoIncrement;

    @Index()
    String debtorId;
    
    @Index(unique: true)
    String debtId; 
    
    @Index()
    String saleId;
    
    //amount owe
    double amount;

    // amount paid
    double balance;

    @Index()
    String status;
    
    DateTime createdAt;
    DateTime? updatedAt;

    Debt({
      required this.debtorId,
      required this.debtId,
      required this.saleId,
      required this.amount,
      required this.balance,
      required this.status,
      required this.createdAt,
      this.updatedAt
    });

  }