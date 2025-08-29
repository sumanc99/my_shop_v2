import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:intl/intl.dart';
import 'package:my_shop_v2/data/models/inventory.dart';
import 'package:my_shop_v2/theme/app_theme.dart';
import 'package:my_shop_v2/utils/format_currency.dart';
import 'package:my_shop_v2/utils/format_quantity.dart';
import 'package:my_shop_v2/view_models/inventroy_viewmodel.dart';
import 'package:my_shop_v2/views/widgets/app_elevated_button.dart';
import 'package:my_shop_v2/views/widgets/app_icon_button_rounded.dart';
import 'package:my_shop_v2/views/widgets/app_text.dart';
import 'package:my_shop_v2/views/widgets/app_text_field.dart';
import 'package:my_shop_v2/views/widgets/discount_dialog.dart';
import 'package:provider/provider.dart';


class TapPiecesSellDialog extends StatefulWidget {

  final Inventory product;

  const TapPiecesSellDialog({
    super.key,
    required this.product
  });

  @override
  State<TapPiecesSellDialog> createState() => _TapPiecesSellDialogState();
}

class _TapPiecesSellDialogState extends State<TapPiecesSellDialog> {

 final _itemQuantityController = TextEditingController();

void _showDiscountDialog(BuildContext context,{
  required double price
}) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return  DiscountDialog(
          price: price,
        );
      },
    );
}
@override
void initState() {
  super.initState();
  final viewModel = context.read<InventroyViewmodel>();
  viewModel.init();
  _itemQuantityController.text = viewModel.itemQuantity.toInt().toString();

}

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final viewModel = context.watch<InventroyViewmodel>();

    final itemCount = viewModel.itemCount ?? widget.product.piecesCount;


    return SingleChildScrollView(
      child: Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
        ),
        elevation: 0,
        backgroundColor: Colors.transparent,
        
        child: Container(
          width: 300.w, 
          padding: EdgeInsets.all(AppSpacing.md.w),
            decoration: BoxDecoration(
              color: Colors.white, // White background for the content card
              borderRadius: BorderRadius.circular(10.r),
          ),
          child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             
              Padding(
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.md.w, vertical: AppSpacing.md.h),
                child: Column(
                  
                  children: [
                     Row(
                      children: [
                        Flexible(
                          child: Center(
                            child: AppText(
                              text: "Pieces: ${formatQuantity(itemCount)}".toUpperCase(),
                              style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black54, 
                              ),
                              fontSize: 18,
                            ),
                          ),
                        ),
                      
                      ],
                     ),
                    SizedBox(height: AppSpacing.xs.h),
                    
                    Row(
                      children: [
                        Flexible(
                          child: Center(
                            child: AppText(
                              text: "${widget.product.itemName} ${widget.product.label}".toUpperCase(),
                              style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black87,
                              ),
                              fontSize: 18,
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      
                      ],
                     ),
                  SizedBox(height: AppSpacing.md.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                       SizedBox(
                        width: 0.21.sh,
                         child: AppTextField(
                              controller:_itemQuantityController, 
                              labelText: "Quantity",
                              errorText: viewModel.itemQuantityError,
                              onChanged: viewModel.validateInputQuantity,
                              keyboardType: TextInputType.number,
                              centerText: true,
                               textStyle: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black87,
                                  fontSize: 24.sp,
                              ),
                          ),
                       ),
                      
                      ],
                     ),
                    
                  SizedBox(height: AppSpacing.lg.h),
               
                   Row(
                      children: [
                        Flexible(
                          child: Center(
                            child: AppText(
                              text: "Pieces Price: ${formatNumber(widget.product.piecePrice!)}".toUpperCase(),
                              style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                              ),
                              fontSize: 18,
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      
                      ],
                    ),
                  SizedBox(height: AppSpacing.md.h),
                  if(viewModel.isDicounted(
                    itemId: widget.product.itemId,
                    productType: "pieces",
                  )|| viewModel.discount !=0)...[
                    AppText(
                         text: "discount: ${formatNumber(viewModel.discount)}".toUpperCase(),
                         style: theme.textTheme.titleMedium?.copyWith(
                             fontWeight: FontWeight.w600,
                             color: Colors.black87,
                         ),
                         fontSize: 18,
                         textAlign: TextAlign.center,
                       ),
                       SizedBox(height: AppSpacing.md.h),
                  ]else...[
                   Row(
                      children: [
                        Flexible(
                          child: Center(
                            child: InkWell(
                              onTap:(){
                                _showDiscountDialog(context,
                                price:widget.product.piecePrice!,
                                );
                              },
                              child: AppText(
                                text: "tap to apply discount".toUpperCase(),
                                style: theme.textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black87,
                                ),
                                fontSize: 18,
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                        ),
                      
                      ],
                    ),
                  SizedBox(height: AppSpacing.md.h),
                  ],
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                       AppRoundButton(
                        icon:Icons.remove,
                        onPressed: (){
                            if(viewModel.itemCount!=null){
                              viewModel.decreaseItemQuantity(widget.product.piecesCount!);
                              _itemQuantityController.text = viewModel.itemQuantity.toInt().toString();
                            } 
                        },
                      ),
                       AppRoundButton(
                        icon:Icons.add,
                        onPressed: (){
                          viewModel.increaseItemQuantity(widget.product.piecesCount!);
                          _itemQuantityController.text = viewModel.itemQuantity.toInt().toString();
                        },
                      ),
                      
                      ],
                    ),
                SizedBox(height: AppSpacing.lg.h),
                SizedBox(
                  width: 400.w,
                  child: AppElevatedButton(
                    text: "Add Product",
                    onPressed: (){
                      final success = viewModel.addtoCart(
                        value:  _itemQuantityController.text,
                        quantity:  widget.product.piecesCount!,
                        product: widget.product,
                        productPrice: widget.product.piecePrice!,
                        productType: "pieces",
                      ); 

                      if(success){
                        Navigator.pop(context);
                      }
                    },
                  ),
                )
              ])),
          ],
          ),
        ),
      ),
    );
  }
}


