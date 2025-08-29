import 'package:flutter/material.dart';
import 'package:isar/isar.dart';
import 'package:my_shop_v2/data/models/debtors.dart';
import 'package:my_shop_v2/data/models/debts.dart';
import 'package:my_shop_v2/data/models/deposits.dart';
import 'package:my_shop_v2/data/models/inventory.dart';
import 'package:my_shop_v2/data/models/sales.dart';
import 'package:my_shop_v2/data/models/shop_details.dart';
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

   Future<List<Debtor>> loadDebtors() async {
    try {

      List<Debtor> debtors = await isar.debtors.where().findAll();
      return debtors;
    } catch (e) {
      debugPrint('Error loading debtors: $e');
      return [];
    }
   }

  Future<ShopDetail?> loadShopdetails() async {
    try {

      ShopDetail? shopDetail = await isar.shopDetails.where().findFirst();
      return shopDetail;
    } catch (e) {
      debugPrint('Error loading ShopDetails: $e');
      return null;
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


  
   Future<void> saveSales({required List<Sale> items}) async{

    try{
      List<Inventory> itemsToUpdate = [];

      for (Sale item in items) {

            final value = await isar.inventorys
                            .where()
                            .itemIdEqualTo(item.itemId)
                            .findFirst();

          if(item.unitType == 'packs'){

            final double newCount = value!.packCount! - item.quantity; 

            value.packCount = newCount;

            itemsToUpdate.add(value);
          }
          if(item.unitType == 'pieces'){

            final double newCount = value!.piecesCount! - item.quantity; 

            value.piecesCount = newCount;

            itemsToUpdate.add(value);
          }
      }

      await isar.writeTxn(()async{
        await isar.inventorys.putAll(itemsToUpdate);
      });

      await isar.writeTxn(()async{
        await isar.sales.putAll(items);
      });

    }catch(e){
      debugPrint('Error saving items: $e');
    }
  }


  Future<void> addNewDebtor({
    required Debtor debtor,
    required Debt debt,
    Deposit? deposit,
  }) async{

    try{
      await isar.writeTxn(()async{
        if(deposit != null){
          await isar.debtors.put(debtor);
          await isar.deposits.put(deposit);
          await isar.debts.put(debt);
        }else{
          await isar.debtors.put(debtor);
          await isar.debts.put(debt);

        }
      });
    }catch(e){
      debugPrint('Error adding shop item: $e');
    }
  }
  
  
  Future<void> addNewDebt({
    required Debt debt,
    Deposit? deposit,
  }) async{

    try{
      await isar.writeTxn(()async{
        if(deposit != null){
          await isar.deposits.put(deposit);
          await isar.debts.put(debt);
        }else{
          await isar.debts.put(debt);

        }
      });
    }catch(e){
      debugPrint('Error adding shop item: $e');
    }
  }

  Future<List<Sale>> getSalesForDate(DateTime date) async {
      try {

        // restting the time part of the DateTime object 
        final start = DateTime(date.year, date.month, date.day);
        // creating the end of the day
        final end = start.add(const Duration(days: 1));

        return await isar.sales
            .filter()
            .createdAtBetween(start, end)
            .returnStatusIsNull()
            .findAll();
      }catch(e){
        debugPrint('Error Getting Sales by Date: $e');
        return [];
      }
    }
   Future<List<Sale>> getSales() async {
      try {

        return await isar.sales
            .filter()
            .returnStatusIsNull()
            .findAll();
        
      }catch(e){
        debugPrint('Error Getting All Sales: $e');
        return [];
      }
    }
  Future<List<Sale>> getSalesById(String saleId) async {
      try {
        return isar.sales.where()
                          .filter()
                          .returnStatusIsNull()
                          .saleIdEqualTo(saleId)
                          .findAll();
      } catch (e) {
        debugPrint('Error fetching sale by ID: $e');
        return [];
      }
  }
}