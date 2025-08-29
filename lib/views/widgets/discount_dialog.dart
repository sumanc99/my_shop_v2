import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_shop_v2/theme/app_theme.dart';
import 'package:my_shop_v2/utils/currency_input_formatter.dart';
import 'package:my_shop_v2/view_models/inventroy_viewmodel.dart';
import 'package:my_shop_v2/views/widgets/app_elevated_button.dart';
import 'package:my_shop_v2/views/widgets/app_text_field.dart';
import 'package:provider/provider.dart';


// This is the dialog widget for credit input
class DiscountDialog extends StatefulWidget {
  final double price;
  const DiscountDialog({
    super.key,
    required this.price
  });

  @override
  State<DiscountDialog> createState() => _DiscountDialogState();
}

class _DiscountDialogState extends State<DiscountDialog> {

  final TextEditingController _discountController = TextEditingController();




  @override
  void dispose() {
    _discountController.dispose();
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
        width: 200.w, // Example width, adjust as needed
        padding: EdgeInsets.all(AppSpacing.xl.w),
        decoration: BoxDecoration(
          color: Colors.white, // White background for the content card
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min, // Wrap content vertically
          children: [
            
           
            SizedBox(height: AppSpacing.md.h),
           
            // item size
            AppTextField(
                controller: _discountController,
                labelText: "Discount",
                errorText: viewModel.discountError,
                onChanged: viewModel.validateDiscount,
                keyboardType: TextInputType.number,
                inputFormatters: [ThousandsSeparatorInputFormatter()],
            ),
         
           
            SizedBox(height: AppSpacing.xl.h),
          
              SizedBox(
              width: double.infinity,
              child:  AppElevatedButton(
                  text: "AddNew Item",
                    onPressed: (){
                     
                      String discount = _discountController.text;
                      
        
                      final bool success =  viewModel.applyDiscount(
                        widget.price, 
                        discount
                      );
                       
                      
                      if(success){
                          Navigator.of(context).pop(); 
                         
                      }
        
                    
                  },
                ),
              ),
            
            
        
            SizedBox(height: AppSpacing.md.h),
            
          ],
        ),
      ),
    );
  }
}


