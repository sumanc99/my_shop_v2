import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_shop_v2/theme/app_theme.dart';
import 'package:my_shop_v2/utils/currency_input_formatter.dart';
import 'package:my_shop_v2/view_models/inventroy_viewmodel.dart';
import 'package:my_shop_v2/views/widgets/app_elevated_button.dart';
import 'package:my_shop_v2/views/widgets/app_text.dart';
import 'package:my_shop_v2/views/widgets/app_text_field.dart';
import 'package:provider/provider.dart';


// This is the dialog widget for credit input
class UpdateItemFieldDialog extends StatefulWidget {

  final double oldValue;
  final String itemId;
  final String fieldName;
  final String title;

  const UpdateItemFieldDialog ({
    super.key,
    required this.oldValue,
    required this.fieldName,
    required this.itemId,
    required this.title,
  });

  @override
  State<UpdateItemFieldDialog> createState() => _UpdateItemFieldDialogState();
}

class _UpdateItemFieldDialogState extends State<UpdateItemFieldDialog> {

  final TextEditingController _itemFieldController = TextEditingController();



@override
void initState() {
  super.initState();
  context.read<InventroyViewmodel>().init();
  // _itemNameController.text = widget.itemName;
  // _labelController.text = widget.label;

   _itemFieldController.text = widget.oldValue.toInt().toString();
  
}

  @override
  void dispose() {
    _itemFieldController.dispose();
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
              Align(
                alignment: Alignment.topRight,
                child: IconButton(
                  icon: Icon(Icons.close, color: Colors.black87, size: 24.sp), // Close icon
                  // onPressed: widget.onClose,
                  onPressed:() => Navigator.pop(context),
                ),
              ),
              Align(
                alignment: Alignment.topLeft,
                child: AppText(
                  text:  'Update ${widget.title}'.toUpperCase(),
                  textAlign: TextAlign.center,
                  fontSize: 18,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
              ),
            
              
              SizedBox(height: AppSpacing.md.h),
              if(widget.fieldName == 'packcount')...[

                // packcount
                AppTextField(
                    controller: _itemFieldController, 
                    labelText: widget.fieldName,
                    errorText: viewModel.packCountError,
                    onChanged: viewModel.validatePackcount,
                    keyboardType: TextInputType.number,
                ),
              ], 
              
              if(widget.fieldName == 'packprice')...[

                // packcount
                AppTextField(
                    controller: _itemFieldController, 
                    labelText: widget.fieldName,
                    errorText: viewModel.packPriceError,
                    onChanged: viewModel.validatePackPrice,
                    keyboardType: TextInputType.number,
                    inputFormatters: [ThousandsSeparatorInputFormatter()],
                ),
              ],
              
              if(widget.fieldName == 'piececount')...[

                // packcount
                AppTextField(
                    controller: _itemFieldController, 
                    labelText: widget.fieldName,
                    errorText: viewModel.pieceCountError,
                    onChanged: viewModel.validatePiececount,
                    keyboardType: TextInputType.number,
                ),
              ],


              if(widget.fieldName == 'piecesprice')...[

                // packcount
                AppTextField(
                    controller: _itemFieldController, 
                    labelText: widget.fieldName,
                    errorText: viewModel.piecePriceError,
                    onChanged: viewModel.validatePiecePrice,
                    keyboardType: TextInputType.number,
                    inputFormatters: [ThousandsSeparatorInputFormatter()],
                ),
              ],
             
                       
             
              SizedBox(height: AppSpacing.xl.h),
              if(viewModel.loading)...[
                 const CircularProgressIndicator(),
              ]else...[
                SizedBox(
                width: double.infinity,
                child:  AppElevatedButton(
                    text: "Update",
                      onPressed: ()async{
                        
                        // String packCount = _itemFieldController.text.trim();
                        
                        if(widget.fieldName == 'packcount'){
                          
                          String packCount = _itemFieldController.text.trim();

                          final bool success = await viewModel.updateInventoryFields(
                              id: widget.itemId,
                              packsCount: packCount,
                          );
                        
                          if(success){
                              Navigator.of(context).pop(); 
                              SnackBar snackBar = SnackBar(
                                content: Text("Item Updated Successfully."),
                              );
                              ScaffoldMessenger.of(context).showSnackBar(snackBar);
                          }

                        }
                        if(widget.fieldName == 'packprice'){
                          
                          String packPrice = _itemFieldController.text.trim();

                          final bool success = await viewModel.updateInventoryFields(
                              id: widget.itemId,
                              packprice: packPrice,
                          );
                        
                          if(success){
                              Navigator.of(context).pop(); 
                              SnackBar snackBar = SnackBar(
                                content: Text("Item Updated Successfully."),
                              );
                              ScaffoldMessenger.of(context).showSnackBar(snackBar);
                          }

                        }

                        if(widget.fieldName == 'piececount'){
                          
                          String pieceCount = _itemFieldController.text.trim();
                          
                          final bool success = await viewModel.updateInventoryFields(
                              id: widget.itemId,
                              piecesCount: pieceCount,
                          );
                        
                          if(success){
                              Navigator.of(context).pop(); 
                              SnackBar snackBar = SnackBar(
                                content: Text("Item Updated Successfully."),
                              );
                              ScaffoldMessenger.of(context).showSnackBar(snackBar);
                          }
                        }
                        if(widget.fieldName == 'piecesprice'){
                          
                          String piecePrice = _itemFieldController.text.trim();
                          
                          final bool success = await viewModel.updateInventoryFields(
                              id: widget.itemId,
                              piecePrice: piecePrice,
                          );
                        
                          if(success){
                              Navigator.of(context).pop(); 
                              SnackBar snackBar = SnackBar(
                                content: Text("Item Updated Successfully."),
                              );
                              ScaffoldMessenger.of(context).showSnackBar(snackBar);
                          }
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


