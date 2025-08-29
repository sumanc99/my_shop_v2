
import 'package:flutter/material.dart';
import 'package:my_shop_v2/data/models/shop_details.dart';
// import 'package:my_shop_v2/data/db/isar_schemas.dart';
import 'package:my_shop_v2/data/models/users.dart';
import 'package:my_shop_v2/data/repositories/shop_user_repo.dart';
import 'package:my_shop_v2/utils/password_encrypt.dart';
import 'package:uuid/uuid.dart';

class ShopUserViewmodel extends ChangeNotifier{

  final ShopUserRepository _repo;

  ShopUserViewmodel({required ShopUserRepository repo}): _repo = repo;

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

  // field specific errors
  String? _fullNameError;
  String? _phoneNumberError;
  String? _shopNameError;
  String? _shopAddressError;
  String? _businessTypeError;
  String? _passwordError;
  String? _confirmPasswordError;

  // field specific getters
  String? get fullNameError => _fullNameError;
  String? get phoneNumberError => _phoneNumberError;
  String? get shopNameError => _shopNameError;
  String? get shopAddressError => _shopAddressError;
  String? get businessTypeError => _businessTypeError;
  String? get passwordError => _passwordError;
  String? get confirmPasswordError => _confirmPasswordError;

   // field specific setters
  void _setFullName(String? message){
    _fullNameError = message;
    notifyListeners();
  }
  void _setPhoneNumber(String? message){
    _phoneNumberError = message;
    notifyListeners();
  }
  void _setShopName(String? message){
    _shopNameError = message;
    notifyListeners();
  }
  void _setShopAddress(String? message){
    _shopAddressError = message;
    notifyListeners();
  }
  
  void _setBusinessType(String? message){
    _businessTypeError = message;
    notifyListeners();
  }
  void _setPassword(String? message){
    _passwordError = message;
    notifyListeners();
  }
  void _setConfirmPassword(String? message){
    _confirmPasswordError = message;
    notifyListeners();
  }


  // ---- Field Specific Validators ----
  // fullname
  bool validateFullName(String value) {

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
  // phonenumber
  bool  validatePhoneNumber(String value) {

    final trimmed = value.trim();

    if (trimmed.isEmpty) {
      _setPhoneNumber('Enter Your PhoneNumber');
    }else{
       _setPhoneNumber(null);
       final numberRegex = RegExp(r'^[0-9]+$');
    
        if (!numberRegex.hasMatch(trimmed)) {
          _setPhoneNumber('Enter a valid  PhoneNumber');
        }

        if(trimmed.length == 11){
            final phoneRegex = RegExp(r'^0[789][0-1]\d{8}$');
            if (!phoneRegex.hasMatch(trimmed)) {
              _setPhoneNumber('Enter a valid  PhoneNumber');
            }
        }else if(trimmed.length > 11){
          _setPhoneNumber('Enter a valid  PhoneNumber');
        }else{

        }

    }

    
    
    return phoneNumberError == null;
  }

  // shopname
  bool validateShopName(String value) {

    final trimmed = value.trim().toLowerCase();
    if (trimmed.isEmpty) {
      _setShopName('Enter Your ShopName');
    }else{
     _setShopName(null);

    }
    
    return shopNameError == null;
  }
  // shopaddress
  bool validateShopAddress(String value) {

    final trimmed = value.trim().toLowerCase();
    if (trimmed.isEmpty) {
      _setShopAddress('Enter Your ShopAddress');
    }else{
     _setShopAddress(null);

    }
    
    return shopAddressError == null;
  }
  // business type
  bool validateBusinessType(String value) {

    final trimmed = value.trim().toLowerCase();
    if (trimmed.isEmpty) {
      _setBusinessType('Enter Your BusinessType');
    }else{
     _setBusinessType(null);

    }
    
    return shopAddressError == null;
  }

  // password

   bool validatePassword(String value){

    if(value.isEmpty){
      _setPassword("Provide Password");
    }else{
      _setPassword(null);
      final trimmedValue = value.trim();

      if (trimmedValue.length < 8) {
        _setPassword('At least 8 characters');
      }
    }

    return passwordError == null;
  }

  // confirm password
   bool validateConfirmPassword(String value){

    if(value.isEmpty){
      _setConfirmPassword("Provide ConfirmPassword");
    }else{
       _setConfirmPassword(null);
      final trimmedValue = value.trim();
      
      if (trimmedValue.length < 8) {
        _setConfirmPassword('At least 8 characters');
      }
      
      
    }
    return confirmPasswordError == null;
  }


 // compare password and confirm password
  bool _confirmPassword(confirmPassword,password){

    if(confirmPassword != password){
      _setConfirmPassword('Passwords must match');
      return false;
    }
    return true;
  }

   Future<bool> registerUser({
    required String password,
    required String confirmPassword,
    required String fullName,
    required String phone,
    required String shopName,
    required String shopAddress,
    required String businessType,
  }) async{

    bool validfullName = validateFullName(fullName);
    bool validPhone =  validatePhoneNumber(phone);
    bool validShopName =  validateShopName(shopName);
    bool validShopAddress =  validateShopAddress(shopAddress);
    bool validBusinessType =  validateBusinessType(businessType);
    bool validPassword = validatePassword(password);
    bool validConfirmPassword = validateConfirmPassword(confirmPassword);

    if(validConfirmPassword){
      // compare password and confirm password
      validConfirmPassword = _confirmPassword(confirmPassword,password);
    }

    if(
      validPassword 
      && 
      validConfirmPassword
      &&
      validfullName
      &&
      validPhone
      &&
      validShopName
      &&
      validShopAddress
      &&
      validBusinessType
    ){
      _setLoading(true);

      try{
        
        final userId = Uuid().v4();
        final shopId = Uuid().v4();
        final hashedPassword = PasswordEncrypt.hashedPassword(password: password);
        final createdAt = DateTime.now();

       final user = User(
        userId: userId, 
        shopId: shopId, 
        fullName: fullName, 
        phoneNumber: phone.trim(), 
        password: hashedPassword, 
        createdAt: createdAt
        );

        final shopdetail = ShopDetail(
          shopId: shopId, 
          shopType: businessType, 
          shopName: shopName, 
          shopAddress: shopAddress, 
          createdAt: createdAt
        );

        await _repo.registerUser(
          user:user,
          shopdetail:shopdetail
          );

        _setLoading(false);
        return true;

      }catch(e){

        return false;
      }

    }

    // _setLoading(true);

    return false;


  }

     Future<bool> login({required String password}) async{

 
    bool validPassword = validatePassword(password);

   
    if(validPassword){

      try{

        _setLoading(true);

        final hashedPassword = await _repo.retrivePassword();

        final bool reHashedPassword = PasswordEncrypt.reHashedPassword(
          password: password, hashedPassword: hashedPassword);

        _setLoading(false);
       
       if(!reHashedPassword){
          _setPassword("Invalid Password");
       }


        return reHashedPassword;

      }catch(e){
        _setLoading(false);
        return false;
      }

    }

   

    return false;


  }


    
}
