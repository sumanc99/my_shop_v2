import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_shop_v2/theme/app_theme.dart';
import 'package:my_shop_v2/view_models/inventroy_viewmodel.dart';
import 'package:my_shop_v2/views/widgets/app_elevated_button.dart';
import 'package:my_shop_v2/views/widgets/app_text.dart';
import 'package:my_shop_v2/views/widgets/app_text_field.dart';
import 'package:provider/provider.dart';


// This is the dialog widget for credit input
class AddNewItemDialog extends StatefulWidget {
  
  const AddNewItemDialog ({
    super.key,
  });

  @override
  State<AddNewItemDialog> createState() => _AddNewItemDialogState();
}

class _AddNewItemDialogState extends State<AddNewItemDialog> {

  final TextEditingController _itemNameController = TextEditingController();
  final TextEditingController _labelController = TextEditingController();


@override
void initState() {
  super.initState();
  context.read<InventroyViewmodel>().init();
}

  @override
  void dispose() {
    _itemNameController.dispose();
    _labelController.dispose();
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
              
              if(viewModel.duplicateError)...[

               AppText(
                  text:  'Item Already Exist',
                  textAlign: TextAlign.center,
                  fontSize: 18,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.redAccent,
                  ),
                ),
              ],
              SizedBox(height: AppSpacing.md.h),
              // item name
              AppTextField(
                  controller: _itemNameController, 
                  labelText: "ItemName",
                  errorText: viewModel.itemNameError,
                  onChanged: viewModel.validateItemName,
              ),
              SizedBox(height: AppSpacing.xl.h),
              // item size
              AppTextField(
                  controller: _labelController,
                  labelText: "Size",
                  errorText: viewModel.labelError,
                  onChanged: viewModel.validateSize,
              ),
           
             
              SizedBox(height: AppSpacing.xl.h),
              if(viewModel.loading)...[
                 const CircularProgressIndicator(),
              ]else...[
                SizedBox(
                width: double.infinity,
                child:  AppElevatedButton(
                    text: "AddNew Item",
                      onPressed: ()async{

                        String itemName = _itemNameController.text.trim().toLowerCase();
                        String label = _labelController.text.trim().toLowerCase();

                        final bool success = await viewModel.addItemToInventory(
                          name: itemName,
                          label: label,
                        );
                        
                        if(success){
                            Navigator.of(context).pop(); 
                            SnackBar snackBar = SnackBar(
                              content: Text("Item Added Successfully."),
                            );
                            ScaffoldMessenger.of(context).showSnackBar(snackBar);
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


