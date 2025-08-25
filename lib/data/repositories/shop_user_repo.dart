import 'package:isar/isar.dart';
import 'package:my_shop_v2/data/models/shop_details.dart';
import 'package:my_shop_v2/data/models/users.dart';

class ShopUserRepository{
   // db connection and functions simple interface
  final Isar isar;

  ShopUserRepository({required this.isar});

   Future<void> registerUser({
    required User user,
    required ShopDetail shopdetail,
    })async{

    await isar.writeTxn(
      ()async{
        await isar.users.put(user);
        await isar.shopDetails.put(shopdetail);
      }
    );
  }

  Future<String> retrivePassword()async{
    String password = "";

    final userCount = await isar.users.count();

    User? onlyUser;
    
    if (userCount == 1) {
      onlyUser = await isar.users.where().findFirst();

      if(onlyUser!=null){
         password = onlyUser.password;
      }
      
    }else{
      password = "";
    }
   

    return password;
  }


  
}