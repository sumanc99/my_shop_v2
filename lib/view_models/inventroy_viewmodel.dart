import 'dart:math';

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:my_shop_v2/data/models/debtors.dart';
import 'package:my_shop_v2/data/models/debts.dart';
import 'package:my_shop_v2/data/models/deposits.dart';
// import 'package:my_shop_v2/data/models/item_variation.dart';
import 'package:my_shop_v2/data/models/inventory.dart';
import 'package:my_shop_v2/data/models/sale_history.dart';
import 'package:my_shop_v2/data/models/sale_summary.dart';
import 'package:my_shop_v2/data/models/sales.dart';
import 'package:my_shop_v2/data/models/shop_details.dart';
import 'package:my_shop_v2/data/repositories/inventory_repo.dart';
import 'package:uuid/uuid.dart';

class InventroyViewmodel extends ChangeNotifier{

  final InventoryRepository _repo;

  List<Inventory> _items = [];

  List<Inventory> _saleInventory = [];

  List<Debtor> _debtors = [];

  List<Sale> _saleItems = [];

  ShopDetail? _shopDetail;

  List<SaleSummary> _salesSummary= [];
  List<SaleSummary> get salesSummary => _salesSummary;  

  List<SaleHistory> _salesHistory = [];
  List<SaleHistory> get salesHistory => _salesHistory;  
  
  // List<Sale> _sale = [];
  // List<Sale> get sale => _sale;

  // hold current sale for receipt screen
  List<Sale> _receiptsaleItems = [];
  
  double _saleItemsTotal = 0;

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
    // _searchQuery = null;
    _itemCount = null;
    _itemQuantity = 0;
    _discount = 0;
    _discountError = null;
    _itemQuantityError = null;
    _fullNameError = null;
    _phoneNumberError = null;
    _depositError = null;
  }

  Future<void> loadItems()async{

     final items = await _repo.loadItems();
     final listOfDebtors = await _repo.loadDebtors();

     final details = await _repo.loadShopdetails();
     final summary = await getTodaysRecord();

     final history = await getAllSalesRecord();

     if(details !=null){
      _setShopDetail(details);
     }

     if(summary.isNotEmpty){
       _salesSummary = summary;
     }
     if(history.isNotEmpty){
       _salesHistory = history;
     }

     if(items != null){
        _items = items;
        _saleInventory = filterForSale(items);
        _debtors = listOfDebtors;
        notifyListeners();
     }


    
  }

  List<Inventory> get items => _items;

  List<Inventory> get saleInventory => _saleInventory;
  List<Debtor> get debtors => _debtors;

  void _setSaleInventory(List<Inventory> items){
      _saleInventory = items;
      notifyListeners();
  }
  
  
  ShopDetail? get shopDetail => _shopDetail;

  void _setShopDetail(ShopDetail detail ){
      _shopDetail = detail;
      notifyListeners();
  }

  String _saleIdHolder = "";

  String get saleIdHolder => _saleIdHolder;

  void _setsaleIdHolder(String id){
      _saleIdHolder = id;
      notifyListeners();
  }
  
  
  

  List<Sale> get receiptsaleItems => _receiptsaleItems;

  void _setreceiptsaleItems(List<Sale> sales){
      _receiptsaleItems = sales;
      notifyListeners();
  }

  List<Sale> get saleItems => _saleItems;
  double get saleItemsTotal => _saleItemsTotal;

  void _setSaleItems(Sale? item){

      if(item != null){
          _saleItems.insert(0, item); 
          _setSaleItemsTotal();
      }else{
        _saleItems = [];
        _setSaleItemsTotal();
      }

      notifyListeners();
  }

  void _setSaleItemsTotal(){
     
    final total = saleItems.fold<double>(
          0,
          (sum, item) {
            return sum +   (item.totalAmount);
          },
      );
    _saleItemsTotal = total;
   
    notifyListeners();
  }

  void resetSaleItemsList(){
    if(_saleItems.isNotEmpty){
      _setSaleItems(null);
     _itemCount = null;
     _itemQuantity = 0;
    }
  }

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

// inventory screen method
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
// end of inventory screen method

// salescreen methods

void filterOnSearchQuery(String query){
  
    if(query.isEmpty){
      final filteredProducts = filterForSale(_items);
      _setSaleInventory(filteredProducts);
    }else{

      final filtereditems = _saleInventory.where((product) {
        return product.itemName.contains(query);
      }).toList();

      if(filtereditems.isEmpty){
        final filteredProducts = filterForSale(_items);
        _setSaleInventory(filteredProducts);
      }else{
        _setSaleInventory(filtereditems);
      }

    }
  

}

List<Inventory> filterForSale(List<Inventory> products){

    final filteredProducts = products.where((product) {
      final bool packs = product.packCount != 0 && product.packPrice !=0;
      final bool pieces = product.piecesCount !=0 && product.piecePrice !=0;
      return packs || pieces;
    }).toList();

    return filteredProducts;
}


bool checkProductSaleFieldPackCount(Inventory item){

  if(item.packCount! > 0 && item.packPrice! > 0){
    return true;
  }

  return false;
}

bool checkProductSaleFieldPiecesCount(Inventory item){

  if(item.piecesCount! > 0 && item.piecePrice! > 0){
    return true;
  }

  return false;
}

// help track pack or pieces count when user is selecting item for sale
double? _itemCount;

// getter for itemCount
double? get itemCount => _itemCount;

// setter for searchQueary
void _setItemCount(double? value){
    _itemCount = value;
    notifyListeners();
}

double _itemQuantity = 0;

// getter for itemCount
double get itemQuantity => _itemQuantity;

// setter for searchQueary
void _setItemQuantity(double value){
    _itemQuantity += value;
    notifyListeners();
}
void increaseItemQuantity(double count){
  
  if(itemCount == null){
    if(count == 1){
      _setItemCount(0);
      _setItemQuantity(1);
    }else{  
      _setItemCount(count -1);
      _setItemQuantity(1);
    }
  }else{

    if(itemCount !=0 && itemCount != 0.5){
      _setItemCount(itemCount!-1);
      _setItemQuantity(1);
    }
  }

  _setItemQuantityError(null);
}

void decreaseItemQuantity(double count){
  
  if(itemQuantity >= 1){
    _setItemCount(itemCount!+1);
    _setItemQuantity(-1);
  }
  _setItemQuantityError(null);
}

// validate quantity input
String? _itemQuantityError;

// getter for quantity error
String? get itemQuantityError => _itemQuantityError;

// setter for quantity error
void _setItemQuantityError(String? message ){
    _itemQuantityError = message;
    notifyListeners();
}

bool validateInputQuantity(String value){
_setItemQuantityError(null);
  if(value.isEmpty){
    _setItemQuantityError("Invalid Quantity");
  }else{
    _setItemQuantityError(null);

    final valueRegex = RegExp(r'^(?:[1-9]\d*|0\.5|[1-9]\d*\.5)$');
    if(!valueRegex.hasMatch(value)){
      _setItemQuantityError("Invalid Quantity");
    }


      
     
  }
  return itemQuantityError == null;
}

// add product to cart
bool addtoCart({
  required String value, 
  required double quantity,
  required Inventory product, 
  required double productPrice,
  required String productType
}){

    bool validValue = validateInputQuantity(value);

    double selectedValue = double.parse(value);

    if(validValue && selectedValue <= quantity){

    final itemExistList = saleItems
    .where((item) => item.itemId == product.itemId && item.unitType == productType)
    .toList();

        if(itemExistList.isNotEmpty){
            final sale = itemExistList[0];
            if(sale.discount == 0){
                sale.quantity = selectedValue;
                sale.totalAmount = sale.unitPrice * selectedValue;
                _setSaleItemsTotal();
              return true;
            }else{
              _setItemQuantityError("Already Discounted");
              return false;
            }
        }else{
          if(discount == 0){
            addSaleItem(
              quantity: selectedValue, 
              item: product, 
              price: productPrice, 
              unitType: productType,
              discount: 0
            );
            return true;
          }else{
            addSaleItem(
              quantity: selectedValue, 
              item: product, 
              price: productPrice, 
              unitType: productType,
              discount: discount,
            );
            return true;
          }
        }
    }else{
      _setItemQuantityError("Inavlid Quantity");
    }


    return false;
}

// check if item have already discounted
bool isDicounted({
required String itemId,
required String productType
}){
  
  final itemExistList = saleItems
    .where((item) => item.itemId == itemId && item.unitType == productType)
    .toList();

  if(itemExistList.isNotEmpty && itemExistList[0].discount! > 0){
    return true;
  }
  
  return false;
}
// remove item from the list
 deleteItemFromSaleItemsList(String itemId){
  saleItems.removeWhere((p) => p.itemId == itemId); 
  _setSaleItemsTotal(); 
  // return false;
}

// add sale to saleItems list
double _discount = 0;
double get discount => _discount;

void _setDiscount(double value){
  _discount = value; 
  notifyListeners();
}

String? _discountError;
String? get discountError => _discountError;

void _setDiscountError(String? value){
  _discountError = value; 
  notifyListeners();
}

bool validateDiscount(String value){
     _setDiscountError(null);
    if(value.isEmpty){
      _setDiscountError("Provide Value");
    }else{
       _setDiscountError(null);

     
      final digitsOnly = value.replaceAll(RegExp(r'[^0-9]'), '');
       final valueRegex = RegExp(r'^[1-9][0-9]*$');

      if(!valueRegex.hasMatch(digitsOnly)){
          _setDiscountError("Provide Valid Value");
      }
    }
    // notifyListeners();
    return discountError == null;
}

bool applyDiscount(double price, String value){
  
  if(validateDiscount(value)){
    final digitsOnly = value.replaceAll(RegExp(r'[^0-9]'), '');
    double parseDiscount = double.parse(digitsOnly);
    if(parseDiscount <= price){
      _setDiscount(parseDiscount);
      return true;
    }else{
       _setDiscountError("Provide Valid Value");
    }
  }else{
    _setDiscountError("Provide Valid Value");
  }

  return false;
  
}



void addSaleItem({
  required double quantity, 
  required Inventory item,
  required double price,
  required String unitType,
  required double discount,
}){
    
    if(discount !=0){
        final sale = Sale(
        saleId: "saleId", 
        itemId: item.itemId, 
        itemName: item.itemName, 
        label: item.label, 
        quantity: quantity, 
        unitPrice: price, 
        totalAmount: quantity * (price - discount), 
        saleType: "saleType", 
        unitType: unitType, 
        discount: discount,
        createdAt: DateTime.now()
      );
      _setSaleItems(sale);
    }else{
       final sale = Sale(
        saleId: "saleId", 
        itemId: item.itemId, 
        itemName: item.itemName, 
        label: item.label, 
        quantity: quantity, 
        unitPrice: price, 
        totalAmount: quantity * price, 
        saleType: "saleType", 
        unitType: unitType, 
        discount: discount,
        createdAt: DateTime.now()
      );
      _setSaleItems(sale);
    }
    

}

// saveSales


  /// Generates a user-friendly, unique sale ID string.
    ///
    /// The format is: `SAL-YYYYMMDD-XXXXXXX`
    ///
    /// - `YYYYMMDD`: current date (sortable & traceable)
    /// - `XXXXXXX`: 7-character random alphanumeric code (A–Z, 0–9)
    ///   - Total possible combinations: 36⁷ = ~78.3 billion
    ///   - Safe for high-scale usage (e.g., 1M+ sales/day) with very low collision probability.
    ///
    /// Example output: `SAL-20250709-A7X9Z3K`
    String _generateSaleId() {
      final now = DateTime.now();
      final date = "${now.year}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}";
      final random = Random();
      const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
      final suffix = List.generate(7, (_) => chars[random.nextInt(chars.length)]).join();
      return 'SAL-$date-$suffix';
    }

Future<void> saveSalesItems(String transactionType)async{
  final batchSaleId = _generateSaleId();
  final saleDate = DateTime.now(); 
  for (Sale product in saleItems) {

    product.saleId = batchSaleId;
    product.saleType = transactionType;
    product.createdAt = saleDate;
  }
  _setsaleIdHolder(batchSaleId);
  _setreceiptsaleItems(saleItems);
  await _repo.saveSales(items: saleItems);
  await loadItems();
  _setSaleItems(null);
}


// validate debtor fullname
 String? _fullNameError;
  String? get fullNameError => _fullNameError;
 void _setFullName(String? message){
    _fullNameError = message;
    notifyListeners();
  }
  bool validateDebtorName(String value) {

    if(value.isEmpty){
      _setFullName("Provide FullName");
    }else{
      _setFullName(null);
      final trimmedValue = value.trim().toLowerCase();
      final valueRegex = RegExp(r'^[A-Za-z\s]+$');

      if(!valueRegex.hasMatch(trimmedValue)){
         _setFullName("Provide Valid FullName");
      }
    }
    // notifyListeners();
    return fullNameError == null;
  }

  String? _phoneNumberError;
 String? get phoneNumberError => _phoneNumberError;
   void _setPhoneNumber(String? message){
    _phoneNumberError = message;
    notifyListeners();
  }
 // phonenumber
  bool  validatePhoneNumber(String value) {

    final trimmed = value.trim();

    if (trimmed.isEmpty) {
      _setPhoneNumber('Enter Your PhoneNumber');
    }else{
       _setPhoneNumber(null);
       final numberRegex = RegExp(r'^0[789][0-9]+$');
    
        if (!numberRegex.hasMatch(trimmed)) {
          _setPhoneNumber('Enter a valid  PhoneNumber');
        }else{


          if(trimmed.length == 11){
              final phoneRegex = RegExp(r'^0[789][0-1]\d{8}$');
              if (phoneRegex.hasMatch(trimmed)) {
                _setPhoneNumber(null);
                final result = _debtors.where((debtor) {
                          return debtor.phone == value;
                }).toList();

                if(result.isNotEmpty){
                   _setPhoneNumber('PhoneNumber Already Exist');
                }
              }else{
                _setPhoneNumber('Enter a valid  PhoneNumber');

              }
          }else if(trimmed.length > 11){
            _setPhoneNumber('Enter a valid  PhoneNumber');
          }else if(trimmed.length < 11){
            _setPhoneNumber(null);
          }
        }

    }

    
    
    return phoneNumberError == null;
  }

  String? _depositError;
 String? get depositError => _depositError;
   void _setDepositError(String? message){
    _depositError = message;
    notifyListeners();
  }

  bool validateDeposit(String value) {

    _setPackPrice(null);
    if(value.isEmpty){
      _setDepositError("Provide Value");
    }else{
       _setDepositError(null);

     
      final digitsOnly = value.replaceAll(RegExp(r'[^0-9]'), '');
       final valueRegex = RegExp(r'^[1-9][0-9]*$');

      if(!valueRegex.hasMatch(digitsOnly)){
          _setDepositError("Provide Valid Value");
      }
    }
    // notifyListeners();
    return depositError == null;
  }



Future<bool> saveNewUserCreditSales({
  required String name,
  required String phone,
  String? deposit
})async{

  bool validName = validateDebtorName(name);
  bool validPhone = validatePhoneNumber(phone);

  if(deposit !=null && validateDeposit(deposit) && validName && validPhone){
    final digitsOnly = deposit.replaceAll(RegExp(r'[^0-9]'), '');
    double parseDeposit = double.parse(digitsOnly);

    if(parseDeposit > saleItemsTotal || parseDeposit == saleItemsTotal){
      _setDepositError("Invalid Deposit");
    }else{
      // save with deposit
      final credit = saleItemsTotal; 
      final amount = saleItemsTotal - parseDeposit; 

       await saveSalesItems("credit");

        final debtDate = DateTime.now();
        final newDebtorId = Uuid().v4();
        final newDebtorName = name;
        final phoneNumber = phone;
        final newDebtId = Uuid().v4();
        final newSaleId = saleIdHolder;
        final creditAmount = credit;
        final newbalance = amount;
        final debtStatus = "unpaid";

        final debtor = Debtor(
          debtorId: newDebtorId,
          debtorName: newDebtorName, 
          phone: phoneNumber, 
          createdAt: debtDate,
        );

        final newDebt = Debt(
          debtorId: newDebtorId, 
          debtId: newDebtId, 
          saleId: newSaleId, 
          amount:creditAmount, 
          balance: newbalance, 
          status: debtStatus, 
          createdAt: debtDate
        );

        final newDeposit = Deposit(
          debtorId: newDebtorId,
          depositAmount: parseDeposit,
          createdAt: debtDate,
        );
        
        
      await  _repo.addNewDebtor(
          debtor: debtor,
          debt: newDebt,
          deposit: newDeposit,
        );
        await loadItems();
        return true;

    }
    
  }else if((validName && validPhone)){
    final amount = saleItemsTotal;
    // save with no deposit
    await saveSalesItems("credit");

    final debtDate = DateTime.now();
    final newDebtorId = Uuid().v4();
    final newDebtorName = name;
    final phoneNumber = phone;
    final newDebtId = Uuid().v4();
    final newSaleId = saleIdHolder;
    final creditAmount = amount;
    final newbalance = amount;
    final debtStatus = "unpaid";

    final debtor = Debtor(
      debtorId: newDebtorId,
      debtorName: newDebtorName, 
      phone: phoneNumber, 
      createdAt: debtDate,
    );

    final newDebt = Debt(
      debtorId: newDebtorId, 
      debtId: newDebtId, 
      saleId: newSaleId, 
      amount:creditAmount, 
      balance: newbalance, 
      status: debtStatus, 
      createdAt: debtDate
    );
    
     
   await  _repo.addNewDebtor(
      debtor: debtor, debt: newDebt
    );
    await loadItems();
    return true;
  }

    


    return false;
}


Future<bool> saveOldUserCreditSales({
  required String id,
  String? deposit
})async{



  if(deposit !=null && validateDeposit(deposit) ){
     final digitsOnly = deposit.replaceAll(RegExp(r'[^0-9]'), '');
    double parseDeposit = double.parse(digitsOnly);

    if(parseDeposit > saleItemsTotal || parseDeposit == saleItemsTotal){
      _setDepositError("Invalid Deposit");
    }else{
      // save with deposit
      final credit = saleItemsTotal; 
      final amount = saleItemsTotal - parseDeposit; 

       await saveSalesItems("credit");

        final debtDate = DateTime.now();
        final newDebtId = Uuid().v4();
        final newSaleId = saleIdHolder;
        final creditAmount = credit;
        final newbalance = amount;
        final debtStatus = "unpaid";

      

        final debt = Debt(
          debtorId: id, 
          debtId: newDebtId, 
          saleId: newSaleId, 
          amount:creditAmount, 
          balance: newbalance, 
          status: debtStatus, 
          createdAt: debtDate
        );
        
        final deposit = Deposit(
          debtorId: id,
          depositAmount: parseDeposit,
          createdAt: debtDate,
        );
        
      await  _repo.addNewDebt(
          debt: debt,
          deposit: deposit,
      );
        await loadItems();
        return true;

    }
    
  }else{
    final amount = saleItemsTotal;
    // save with no deposit
    await saveSalesItems("credit");

    final debtDate = DateTime.now();
    final newDebtId = Uuid().v4();
    final newSaleId = saleIdHolder;
    final creditAmount = amount;
    final newbalance = amount;
    final debtStatus = "unpaid";

    

   final debt = Debt(
          debtorId: id, 
          debtId: newDebtId, 
          saleId: newSaleId, 
          amount:creditAmount, 
          balance: newbalance, 
          status: debtStatus, 
          createdAt: debtDate
    );
    
     
   await  _repo.addNewDebt(
      debt: debt
    );
    await loadItems();
    return true;
  }

  

  return false;
}

Future<List<SaleSummary>> getTodaysRecord()async{

  final date = DateTime.now();
  List<SaleSummary> salesSummary= [];

  final sales = await _repo.getSalesForDate(date);

  for(final sale in sales){

   final saleExistList = salesSummary
    .where((item) => item.saleId == sale.saleId)
    .toList();

    if(saleExistList.isNotEmpty){
      saleExistList[0].totalAmount += sale.totalAmount;
    }else{
      final saleSummary = SaleSummary(
        saleId: sale.saleId, 
        totalAmount: sale.totalAmount,
         date: sale.createdAt
      );
      salesSummary.add(saleSummary);
    }

  }
  
  return salesSummary;
}

Future<List<Sale>> getSalesById(String saleId)async{

  final sales =  await _repo.getSalesById(saleId);

  return sales;
  
}

String _getDate(DateTime date){

    String formatedValue = DateFormat('dd-MM-yyyy').format(date);

    return formatedValue; 

    
    
}

Future<List<SaleHistory>> getAllSalesRecord()async{

  final sales = await _repo.getSales();
  
  List<SaleHistory> salesHistory = [];

  for(final sale in sales){

   final saleExistList = salesHistory
    .where((item) => _getDate(item.date) == _getDate(sale.createdAt))
    .toList();

    if(saleExistList.isNotEmpty){
      saleExistList[0].dateSaleTotal += sale.totalAmount;
    }else{
      final history = SaleHistory(
        date:sale.createdAt,
        dateSaleTotal: sale.totalAmount
      );
      salesHistory.add(history);
    }

  }
  return salesHistory;

}

Future<List<Sale>> getTodaysSalesOverview()async{

  final date = DateTime.now();
  final sales = await _repo.getSalesForDate(date);

  return sales;
}
}