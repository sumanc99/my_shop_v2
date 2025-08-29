import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_shop_v2/theme/app_theme.dart';
import 'package:my_shop_v2/utils/currency_input_formatter.dart';
import 'package:my_shop_v2/view_models/inventroy_viewmodel.dart';
import 'package:my_shop_v2/views/widgets/app_elevated_button.dart';
import 'package:my_shop_v2/views/widgets/app_text_field.dart';
import 'package:provider/provider.dart';


// This is the dialog widget for credit input
class AddNewDebtorDialog extends StatefulWidget {
  
  const AddNewDebtorDialog ({
    super.key,
  });

  @override
  State<AddNewDebtorDialog> createState() => _AddNewDebtorDialogState();
}

class _AddNewDebtorDialogState extends State<AddNewDebtorDialog> {

  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _depositController = TextEditingController();


@override
void initState() {
  super.initState();
  context.read<InventroyViewmodel>().init();
}

  @override
  void dispose() {

  _fullNameController.dispose();
   _phoneController.dispose();
  _depositController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

   final viewModel = context.watch<InventroyViewmodel>();

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.r), // Rounded corners for the dialog
      ),
      elevation: 0,
      backgroundColor: Colors.transparent, // Make dialog background transparent
      child: Container(
        width: 280.w, // Example width, adjust as needed
        padding: EdgeInsets.all(AppSpacing.xl.w),
        decoration: BoxDecoration(
          color: Colors.white, // White background for the content card
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min, // Wrap content vertically
            children: [
              
              SizedBox(height: AppSpacing.lg.h),
              // item name
              AppTextField(
                  controller: _fullNameController, 
                  labelText: "FullName",
                  errorText: viewModel.fullNameError,
                  onChanged: viewModel.validateDebtorName,
              ),
              SizedBox(height: AppSpacing.xl.h),
              AppTextField(
                  controller: _phoneController,
                  labelText: "PhoneNumber",
                  errorText: viewModel.phoneNumberError,
                  onChanged: viewModel.validatePhoneNumber,
                  keyboardType: TextInputType.number,
              ),

              SizedBox(height: AppSpacing.xl.h),
              AppTextField(
                  controller: _depositController,
                  labelText: "Deposit",
                  errorText: viewModel.depositError,
                  onChanged: viewModel.validateDeposit,
                  keyboardType: TextInputType.number,
                   inputFormatters: [ThousandsSeparatorInputFormatter()],
              ),
             
              SizedBox(height: AppSpacing.xl.h),
              if(viewModel.loading)...[
                 const CircularProgressIndicator(),
              ]else...[
                SizedBox(
                width: double.infinity,
                child:  AppElevatedButton(
                    text: "Continue",
                      onPressed: ()async{

                        String fullName = _fullNameController.text.trim().toLowerCase();
                        String phone = _phoneController.text.trim().toLowerCase();
                        String deposit = _depositController.text.trim().toLowerCase();

                        final bool success = await viewModel.saveNewUserCreditSales(
                          name: fullName,
                          phone: phone,
                          deposit: deposit
                        );
                        
                        if(success){
                            Navigator.of(context).pop(); 
                            Navigator.of(context).pop(); 
                            
                            Navigator.pushReplacementNamed(context,"/salereceipt");
                        }

                      
                    },
                  ),
                ),
              ],
              

              SizedBox(height: AppSpacing.md.h),
              
            ],
          ),
        ),
      ),
    );
  }
}


