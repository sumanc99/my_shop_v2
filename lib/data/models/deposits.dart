import 'package:isar/isar.dart';

part 'deposits.g.dart';

@collection
class Deposit{

  Id id = Isar.autoIncrement;

  @Index()
  String debtorId;
  //amount deposited by debtor
  double depositAmount;


 
  
  DateTime createdAt;
  DateTime? updatedAt;

  Deposit({
    required this.debtorId,
    required this.depositAmount,
    required this.createdAt,
    this.updatedAt
  });

}