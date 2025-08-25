import 'package:flutter/material.dart';
import 'package:isar/isar.dart';
import 'package:my_shop_v2/data/models/inventory.dart';
// import 'package:my_shop_v2/data/models/item_variation.dart';

class InventoryRepository {
  final Isar isar;

  InventoryRepository({required this.isar});

  Future<Inventory?> ifItemExist({
    required String itemName,
    required String label,
  })async{

    try{

      final item = await isar.inventorys
                                      .filter()
                                      .itemNameEqualTo(itemName.toLowerCase())
                                      .and()
                                      .labelEqualTo(label.toLowerCase())
                                      .findFirst();

      return item;
    }catch(e){
       debugPrint('Error checking item Exist: $e');
       return null;
    }

  }


   Future<void> addItem({required Inventory item}) async{

    try{
      await isar.writeTxn(()async{
        await isar.inventorys.put(item);
      });
    }catch(e){
      debugPrint('Error adding shop item: $e');
    }
  }


    Future<List<Inventory>?> loadItems() async {
    try {

      List<Inventory> items = await isar.inventorys.where().findAll();
      return items;
    } catch (e) {
      debugPrint('Error loading items: $e');
      return [];
    }
   }



   Future<void> updateItem({
    required String itemId,
    required String? itemName,
    required String? label,
   }) async{

    try{
      final item = await isar.inventorys
                                      .where()
                                      .itemIdEqualTo(itemId)
                                      .findFirst();
    if(item !=null){
      final DateTime updateTime = DateTime.now();
      if(itemName !=null){
        item.itemName = itemName;
        item.updatedAt = updateTime;
      }

      if(label !=null){
        item.label = label;
        item.updatedAt = updateTime;
      }

      await isar.writeTxn(()async{
        await isar.inventorys.put(item);
      });
    }

    }catch(e){
      debugPrint('Error adding shop item: $e');
    }
  }
  
  Future<void> updatePackCount({
    required String itemId,
    required double pack,
  }) async{

    try{
      final item = await isar.inventorys
                                      .where()
                                      .itemIdEqualTo(itemId)
                                      .findFirst();
    if(item !=null){
      final DateTime updateTime = DateTime.now();

      item.packCount = pack;
      item.updatedAt = updateTime;

      await isar.writeTxn(()async{
        await isar.inventorys.put(item);
      });
    }

    }catch(e){
      debugPrint('Error Updating Item: $e');
    }
  }

  Future<void> updatePackPrice({
    required String itemId,
    required double price,
  }) async{

    try{
      final item = await isar.inventorys
                                      .where()
                                      .itemIdEqualTo(itemId)
                                      .findFirst();
    if(item !=null){
      final DateTime updateTime = DateTime.now();

      item.packPrice = price;
      item.updatedAt = updateTime;

      await isar.writeTxn(()async{
        await isar.inventorys.put(item);
      });
    }

    }catch(e){
      debugPrint('Error Updating Item: $e');
    }
  }


  Future<void> updatePieceCount({
    required String itemId,
    required double piece,
  }) async{

    try{
      final item = await isar.inventorys
                                      .where()
                                      .itemIdEqualTo(itemId)
                                      .findFirst();
    if(item !=null){
      final DateTime updateTime = DateTime.now();

      item.piecesCount = piece;
      item.updatedAt = updateTime;

      await isar.writeTxn(()async{
        await isar.inventorys.put(item);
      });
    }

    }catch(e){
      debugPrint('Error Updating Item: $e');
    }
  }
  Future<void> updatePiecePrice({
    required String itemId,
    required double price,
  }) async{

    try{
      final item = await isar.inventorys
                                      .where()
                                      .itemIdEqualTo(itemId)
                                      .findFirst();
    if(item !=null){
      final DateTime updateTime = DateTime.now();

      item.piecePrice = price;
      item.updatedAt = updateTime;

      await isar.writeTxn(()async{
        await isar.inventorys.put(item);
      });
    }

    }catch(e){
      debugPrint('Error Updating Item: $e');
    }
  }
}