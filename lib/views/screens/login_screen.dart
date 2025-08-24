import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
// screen util for design adaptation
import 'package:flutter_screenutil/flutter_screenutil.dart';
// the app theme
import 'package:my_shop_v2/theme/app_theme.dart';
// viewmodel
import 'package:my_shop_v2/view_models/shop_user_viewmodel.dart';
// widgets
import 'package:my_shop_v2/views/widgets/app_elevated_button.dart';
import 'package:my_shop_v2/views/widgets/app_text_field.dart';


class LoginScreen extends StatefulWidget {

  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {




  final _passwordController = TextEditingController();
  


  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  
  @override
  Widget build(BuildContext context){
      
  final viewModel = context.watch<ShopUserViewmodel>();




  
    return Scaffold(
      
      body: SafeArea(
        child: Center( // Center the content vertically and horizontally
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.lg.w, // Horizontal padding
              vertical: AppSpacing.xl.h, // Vertical padding
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min, // Prevent Column from taking full height
              crossAxisAlignment: CrossAxisAlignment.center, // Center content horizontally
              children: [

                Center(
              child: Image.asset(
                'assets/concept2.png',
                width: 300.w, // Optional: set width
                height: 300.h, // Optional: set height
                fit: BoxFit.cover, // Optional: adjust how the image fits
              ),
            ),
                SizedBox(
                width: 400.w,
                child:  AppTextField(
                    controller: _passwordController, 
                    labelText: "Password",
                    errorText: viewModel.passwordError,
                    onChanged: viewModel.validatePassword,
                    obscureText: true,
                  ),
                ),
                if(viewModel.loading) ...[
                  const CircularProgressIndicator(),
                ]else ...[
                
                SizedBox(height: AppSpacing.xl.h),

                SizedBox(
                  width: 400.w,
                  child: AppElevatedButton(
                    text: "Login",
                    onPressed: ()async{
                      final String pass = _passwordController.text.trim();
                      final bool success = await viewModel.login(password: pass);

                      if(success && mounted){
                          Navigator.pushReplacementNamed(context, "/home");
                      }
                    },
                                ),
                )
                        
                ],
                // Shop name input field
                // SizedBox(
                //   width: 400.w, // Constrain width for better centering
                //   child: InputField(
                //     labelText: "Shop Name",
                //     hintText: "",
                //     controller: _shopNameController,
                //     validator: Validators.shopName,
                //     enabled: false,
                //   ),
                // ),
                // SizedBox(height: AppSpacing.xl.h),
            
                // // Password input field
                // SizedBox(
                //   width: 400.w, // Constrain width for better centering
                //   child: InputField(
                //     labelText: "Password",
                //     hintText: "*********",
                //     obscureText: true,
                //     keyboardType: TextInputType.visiblePassword,
                //     controller: _passwordController,
                //     validator: Validators.password,
                //   ),
                // ),
                SizedBox(height: AppSpacing.xl.h),
            
                // // Continue Button
                // SizedBox(
                //   width: 400.w, // Constrain width for better centering
                //   child: ElevatedButton(
                //     onPressed: () async{
                //       if(_formKey.currentState!.validate()){
                        
                //         if (user != null){
                //             final check = PasswordEncrypt.reHashedPassword(
                //             password: _passwordController.text.trim(), 
                //             hashedPassword: user.password);
            
                //           if(check){
                //              Navigator.pushReplacementNamed(context,"/login_auth");
                            
                //           }else{
                //             ScaffoldMessenger.of(context).showSnackBar(
                //               SnackBar(
                //                 content: Text('Invalid Password'),
                //                 backgroundColor: colorScheme.error,
                //               ),
                //             );
                //           }
                //         }
            
                //       }
                      
                      
                //     },
                //     child: Text(
                //       'Login',
                //       style: textTheme.labelLarge!.copyWith(
                //         color: colorScheme.onPrimary,
                //         fontSize: 18.sp,
                //       ),
                //     ),
                //   ),
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}