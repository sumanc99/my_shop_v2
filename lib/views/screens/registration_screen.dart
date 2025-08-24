import 'package:flutter/material.dart';
import 'package:my_shop_v2/view_models/shop_user_viewmodel.dart';
import 'package:my_shop_v2/views/widgets/app_text.dart';
import 'package:my_shop_v2/views/widgets/app_text_field.dart';
import 'package:my_shop_v2/views/widgets/app_elevated_button.dart';
// imported providers
import 'package:provider/provider.dart';
// screen util for design adaptation
import 'package:flutter_screenutil/flutter_screenutil.dart';
// the app theme
import 'package:my_shop_v2/theme/app_theme.dart';
// utils classes


class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {







// // Text controllers for input fields
final _fullNameController = TextEditingController();
final _phoneNumberController = TextEditingController();
final _shopNameController = TextEditingController();
final _shopAddressController = TextEditingController();
final _businessTypeController = TextEditingController();
final _passwordController = TextEditingController();
final _confirmPasswordController = TextEditingController();



  @override
  void dispose() {
    // Dispose controllers to prevent memory leaks
    _fullNameController.dispose();
    _phoneNumberController.dispose();
    _shopNameController.dispose();
    _shopAddressController.dispose();
    _businessTypeController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

     final viewModel = context.watch<ShopUserViewmodel>();
   


    return Scaffold(
      body:SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.lg.w, // Horizontal padding from AppSpacing
            vertical: AppSpacing.xl.h, // Vertical padding
          ),
          child: Form(
            // key: _f?ormKey,
            child: Column(
              // crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                
                AppText(
                  text:  'Set Up Your Shop',
                  textAlign: TextAlign.center,
                  fontSize: 29,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: AppSpacing.xl.h),
              // fullname
              AppTextField(
                  controller: _fullNameController, 
                  labelText: "FullName",
                  errorText: viewModel.fullNameError,
                  onChanged: viewModel.validateFullName,
              ),

              SizedBox(height: AppSpacing.xl.h),
              // phonumber
              AppTextField(
                  keyboardType: TextInputType.number,
                  controller: _phoneNumberController, 
                  labelText: "PhoneNumber",
                  errorText: viewModel.phoneNumberError,
                  onChanged: viewModel.validatePhoneNumber,
              ),

              SizedBox(height: AppSpacing.xl.h),
              
              // shopname
              AppTextField(
                  controller: _shopNameController, 
                  labelText: "ShopName",
                  errorText: viewModel.shopNameError,
                  onChanged: viewModel.validateShopName,
      
              ),
            SizedBox(height: AppSpacing.xl.h),
            // shopaddress
              AppTextField(
                  controller: _shopAddressController, 
                  labelText: "ShopAddress",
                  errorText: viewModel.shopAddressError,
                  onChanged: viewModel.validateShopAddress,
              ),
              SizedBox(height: AppSpacing.xl.h),

               AppTextField(
                  controller: _businessTypeController, 
                  labelText: "BusinessType",
                  errorText: viewModel.businessTypeError,
                  onChanged: viewModel.validateBusinessType,
              ),
            
                
                SizedBox(height: AppSpacing.xl.h),
            
                AppTextField(
                      controller: _passwordController, 
                      labelText: "Password",
                      errorText: viewModel.passwordError,
                      onChanged: viewModel.validatePassword,
                      obscureText: true,
                  ),
                 SizedBox(height: AppSpacing.xl.h),
            
                AppTextField(
                      controller: _confirmPasswordController, 
                      labelText: "ConfirmPassword",
                      errorText: viewModel.confirmPasswordError,
                      onChanged: viewModel.validateConfirmPassword,
                      obscureText: true,
                  ),
                SizedBox(height: AppSpacing.xl.h),
              // Continue Button
            if(viewModel.loading) ...[
              const CircularProgressIndicator(),
            ]else ...[

              AppElevatedButton(
                text: "Continue",
                  onPressed: ()async{
                   final bool success = await viewModel.registerUser( 
                    fullName: _fullNameController.text.trim(),
                    phone: _phoneNumberController.text.trim(),
                    shopName: _shopNameController.text.trim(),
                    shopAddress: _shopAddressController.text.trim(),
                    businessType: _businessTypeController.text.trim(),
                    password: _passwordController.text.trim(),
                    confirmPassword: _confirmPasswordController.text.trim(),
                  );

                  if(success && mounted){
                    Navigator.pushReplacementNamed(context, "/login");
                  }
                },
              )
            ]
          // ElevatedButton(
          //   onPressed: () async{
          //     if (_formKey.currentState!.validate()) {
          //         // Form is valid, proceed with submission

          //         // var uuid = Uuid();
          //         // final shopId = uuid.v4();

          //         // final fullname = _fullNameController.text.trim().toLowerCase();
          //         // final phone = _phoneNumberController.text;
          //         // final password = PasswordEncrypt.hashedPassword(
          //         //   password: _passwordController.text);

          //         // final shopName = _shopNameController.text.trim().toLowerCase();
          //         // final shopAddress = _shopAddressController.text.trim().toLowerCase();
          //         // final shopType = _selectedBusinessType;
                  
                  

                

          //         // Navigator.pushReplacementNamed(context,"/login",);

               


                  
          //       } else {
          //         // Form is invalid, show error message
          //         // ScaffoldMessenger.of(context).showSnackBar(
          //         //   SnackBar(
          //         //     content: Text('Please fix the errors in the form'),
          //         //     backgroundColor: colorScheme.error,
          //         //   ),
          //         // );
          //       }
          //     },
          //   // // The button style is entirely managed by ElevatedButtonThemeData in AppTheme
          //   // child: Text(
          //   //   'Continue',
          //   //   style: textTheme.labelLarge!.copyWith(
          //   //     color: colorScheme.onPrimary, // Ensure text color is white as per button style
          //   //     fontSize: 18.sp, // Scaled font size
          //   //   ),
          //   // ),
          // ),
         ],
            ),
          ),
        ),
      ),
    );
  }
}