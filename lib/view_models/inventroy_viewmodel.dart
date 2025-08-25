import 'package:flutter/widgets.dart';
// import 'package:my_shop_v2/data/models/item_variation.dart';
import 'package:my_shop_v2/data/models/inventory.dart';
import 'package:my_shop_v2/data/repositories/inventory_repo.dart';
import 'package:uuid/uuid.dart';

class InventroyViewmodel extends ChangeNotifier{

  final InventoryRepository _repo;

  List<Inventory> _items = [];

  InventroyViewmodel({required InventoryRepository repo}) : _repo = repo{
    loadItems();
  }

  void init() {
    _duplicateError = false;
    _itemNameError = null;
    _labelError = null;
    _pieceCountError = null;
    _packCountError = null;
    _packPriceError = null;
    _piecePriceError = null;
  }

  Future<void> loadItems()async{

     final items = await _repo.loadItems();

     if(items != null){
        _items = items;
        notifyListeners();
     }


    
  }

  List<Inventory> get items => _items;

  bool _loading = false;
  // getter for loading
  bool get loading => _loading;
  // setter for loading
  void _setLoading(bool value){
    _loading = value;
    notifyListeners();
  }

     // hold error the viewmodel have
  // String? _error;

  // getter for error
  // String? get error => _error;

  // // setter for error
  // void _setError(String? message){
  //   _error = message;
  // }

  bool _duplicateError = false;
  // getter for error
  bool get duplicateError => _duplicateError;
  // // setter for error
  void _setDuplicateError(bool value){
    _duplicateError = value;
     notifyListeners();
  }

  // field specific errors
  String? _itemNameError;
  String? _labelError;


  // field specific getters
  String? get itemNameError => _itemNameError;
  String? get labelError => _labelError;

     // field specific setters
  void _setItemName(String? message){
    _itemNameError = message;
    notifyListeners();
  } 
  void _setLabel(String? message){
    _labelError = message;
    notifyListeners();
  }


   // ---- Field Specific Validators ----
  // itemname
  bool validateItemName(String value) {

    // _setItemName(null);
    if(value.isEmpty){
      _setItemName("Provide ItemName");
    }else{
       _setItemName(null);
       final trimmedValue = value.trim().toLowerCase();
       final valueRegex = RegExp(r'^[A-Za-z0-9\s]+$');

      if(!valueRegex.hasMatch(trimmedValue)){
          _setItemName("Provide Valid FullName");
      }
    }
    // notifyListeners();
    return itemNameError == null;
  }

  // label
  bool validateSize(String value) {
    final trimmed = value.trim();

    if (trimmed.isEmpty) {
      _setLabel('Please Enter Item size');
    }else{
      _setLabel(null);
      final sizeRegex = RegExp(r'^[0-9]\d*(\.\d+)?[A-Za-z]*$');
      if (!sizeRegex.hasMatch(trimmed)) {
        _setLabel('Enter a Valid  Size');
      }
    }

    
    return labelError == null;
  }


  Future<bool> checkIfExist({
    required String itemName,
    required String label,
  })async{

    _setLoading(true);
    try {
      final item = await _repo.ifItemExist(itemName: itemName, label: label);

      if(item != null){
        _setDuplicateError(true);
        return true;
      }

    } catch (e) {
      debugPrint('Error checking if item Exist: $e');
    } finally {
      _setLoading(false); // always runs
    }

    return false;
  }

  // add new item to inventory
  Future<bool> addItemToInventory({
    required String name,
    required String label,
    
  })async{

    final bool validName = validateItemName(name);
    final bool validLabel = validateSize(label);

    if(validLabel && validName){

      _setLoading(true);

       final bool exist = await checkIfExist(itemName: name, label: label);

      _setLoading(false);

       if(!exist){

        // item object
        Uuid uuid = Uuid();
        final String itemId = uuid.v4();

        Inventory item = Inventory(
          itemId: itemId, 
          label: label, 
          itemName: name, 
          categoryName: "product", 
          packCount: 0,
          packPrice: 0,
          piecesCount: 0,
          piecePrice: 0,
          createdAt: DateTime.now(),
        );

        // inserting item object
        _setLoading(true);
        await _repo.addItem(item: item);
        await loadItems();
        _setLoading(false);
        return true;
       }
    }

    return false;
  }


  Future<bool> updateItemInInventory({
    required String name,
    required String label,
    required String id,
  })async{

    final bool validName = validateItemName(name);
    final bool validLabel = validateSize(label);

    if(validLabel && validName){

      _setLoading(true);

       final bool exist = await checkIfExist(itemName: name, label: label);

      _setLoading(false);

      if(!exist){


        // updating item object
        _setLoading(true);
        await _repo.updateItem(itemId: id,itemName: name,label: label);
        await loadItems();
        _setLoading(false);
        return true;
      }
    }

    return false;
  }



  

// field specific error
 String? _packCountError;
 String? _packPriceError;
 String? _pieceCountError;
 String? _piecePriceError;


  // field specific getters
  String? get packCountError => _packCountError;
  String? get packPriceError => _packPriceError;
  String? get pieceCountError => _pieceCountError;
  String? get piecePriceError => _piecePriceError;
 

  // field specific setters
  void _setPackCount(String? message){
    _packCountError = message;
    notifyListeners();
  }   
  void _setPackPrice(String? message){
    _packPriceError = message;
    notifyListeners();
  } 
  
  void _setPieceCount(String? message){
    _pieceCountError = message;
    notifyListeners();
  }
  void _setPiecePrice(String? message){
    _piecePriceError = message;
    notifyListeners();
  }

  // packcount
  bool validatePackcount(String value) {

    _setPackCount(null);
    if(value.isEmpty){
      _setPackCount("Provide Value");
    }else{
       _setPackCount(null);
       final trimmedValue = value.trim().toLowerCase();
       final valueRegex = RegExp(r'^[0-9]+$');

      if(!valueRegex.hasMatch(trimmedValue)){
          _setPackCount("Provide Valid Value");
      }
    }
    // notifyListeners();
    return packCountError == null;
  }

  bool validatePackPrice(String value) {

    _setPackPrice(null);
    if(value.isEmpty){
      _setPackPrice("Provide Value");
    }else{
       _setPackPrice(null);
      //  final trimmedValue = value.trim().toLowerCase();
        final digitsOnly = value.replaceAll(RegExp(r'[^0-9]'), '');
       final valueRegex = RegExp(r'^[1-9][0-9]*$');

      if(!valueRegex.hasMatch(digitsOnly)){
          _setPackPrice("Provide Valid Value");
      }
    }
    // notifyListeners();
    return packPriceError == null;
  }
  
  bool validatePiececount(String value) {

    _setPieceCount(null);
    if(value.isEmpty){
      _setPieceCount("Provide Value");
    }else{
       _setPieceCount(null);
       final trimmedValue = value.trim().toLowerCase();
       final valueRegex = RegExp(r'^[0-9]+$');

      if(!valueRegex.hasMatch(trimmedValue)){
          _setPieceCount("Provide Valid Value");
      }
    }
    return pieceCountError == null;
  }

bool validatePiecePrice(String value) {

    _setPiecePrice(null);
    if(value.isEmpty){
      _setPiecePrice("Provide Value");
    }else{
       _setPiecePrice(null);
       final digitsOnly = value.replaceAll(RegExp(r'[^0-9]'), '');
       final valueRegex = RegExp(r'^[1-9][0-9]*$');

      if(!valueRegex.hasMatch(digitsOnly)){
          _setPiecePrice("Provide Valid Value");
      }
    }
    return piecePriceError == null;
  }


  Future<bool> updateInventoryFields({
    required String id,
    String? packsCount,
    String? packprice,
    String? piecesCount,
    String? piecePrice,
  })async{

    if(packsCount !=null){

      final bool validPackcount = validatePackcount(packsCount);
      if(validPackcount){

        double value = double.parse(packsCount);
        _setLoading(true);
          await _repo.updatePackCount(itemId: id,pack: value);
          await loadItems();
        _setLoading(false);
        return true;
      }

    }

    if(packprice !=null){

      final bool validPackPrice = validatePackPrice(packprice);
      final digitsOnly = packprice.replaceAll(RegExp(r'[^0-9]'), '');
      if(validPackPrice){

        double value = double.parse(digitsOnly);
        _setLoading(true);
          await _repo.updatePackPrice(itemId: id,price: value);
          await loadItems();
        _setLoading(false);
        return true;
      }

    }
    
    if(piecesCount !=null){

      final bool validPiececount = validatePiececount(piecesCount);
      if(validPiececount){

        double value = double.parse(piecesCount);
        _setLoading(true);
          await _repo.updatePieceCount(itemId: id,piece: value);
          await loadItems();
        _setLoading(false);
        return true;
      }

    } 
    if(piecePrice !=null){

      final bool validPiecePrice = validatePiecePrice(piecePrice);
      final digitsOnly = piecePrice.replaceAll(RegExp(r'[^0-9]'), '');
      if(validPiecePrice){

        double value = double.parse(digitsOnly);
        _setLoading(true);
          await _repo.updatePiecePrice(itemId: id,price: value);
          await loadItems();
        _setLoading(false);
        return true;
      }

    }
    return false;
  }
  
}