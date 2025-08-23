import 'package:isar/isar.dart';

part 'users.g.dart';

@collection
class User {

  Id id = Isar.autoIncrement;

  @Index(unique:true)
  String userId;

  @Index()
  String shopId;

  @Index(caseSensitive: false)
  String fullName;

  @Index(unique: true)
  String phoneNumber;

  @Index(unique: true)
// • password [hash]
  String password;

  DateTime createdAt;
  DateTime? updatedAt;

  User({
    required this.userId,
    required this.shopId,
    required this.fullName,
    required this.phoneNumber,
    required this.password,
    required this.createdAt,
    this.updatedAt
  });
}


