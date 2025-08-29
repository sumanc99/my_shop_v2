import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:intl/intl.dart';
// import 'package:my_shop_v2/data/models/inventory.dart';
import 'package:my_shop_v2/theme/app_theme.dart';
import 'package:my_shop_v2/utils/format_currency.dart';
// import 'package:my_shop_v2/utils/format_quantity.dart';
import 'package:my_shop_v2/view_models/inventroy_viewmodel.dart';
import 'package:my_shop_v2/views/widgets/app_text.dart';
// import 'package:my_shop_v2/views/widgets/update_inventoryfield_dialog.dart';
// import 'package:my_shop_v2/views/widgets/update_item_dialog.dart';
import 'package:provider/provider.dart';


class CartItemsOverview extends StatefulWidget {

  

  const CartItemsOverview({
    super.key,
  });

  @override
  State<CartItemsOverview> createState() => _CartItemsOverviewState();
}

class _CartItemsOverviewState extends State<CartItemsOverview> {



  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final viewModel = context.watch<InventroyViewmodel>();
   
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.r),
      ),
      elevation: 0,
      backgroundColor: Colors.transparent,
      
      child: SingleChildScrollView(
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
             Align(
                alignment: Alignment.topRight,
                child: IconButton(
                  icon: Icon(Icons.close, color: Colors.black87, size: 24.sp), // Close icon
                  // onPressed: widget.onClose,
                  onPressed:() => Navigator.pop(context),
                ),
              ),
              SizedBox(height: AppSpacing.sm.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.md.w, vertical: AppSpacing.md.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                     Row(
                      children: [
                        Flexible(
                          child: AppText(
                            text: "Selected Items (${viewModel.saleItems.length})".toUpperCase(),
                            style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w600, 
                            ),
                            fontSize: 18,
                          ),
                        ),
                      
                      ],
                     ),
                    SizedBox(height: AppSpacing.xs.h),
                   
                SizedBox(
                  height: 200.h, // give it height for scroll
                  child: ListView.builder(
                    itemCount: viewModel.saleItems.length, // replace with selected cart items
                    itemBuilder: (context, index) {
                      final item =viewModel.saleItems[index];
                      return Row(
                        children: [
                          Expanded(child: _buildCard(context,
                            productName: "${item.itemName} ${item.label}",
                            qty: item.quantity.toInt().toString(),
                            amount: item.totalAmount,
                            onPressed: (){
                              viewModel.deleteItemFromSaleItemsList(item.itemId);
                            }
                          )),
                        ],
                      );
                    },
                  ),
                ),
                 
                SizedBox(height: AppSpacing.lg.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Flexible(
                      child: AppText(
                        text: "Total: ${formatNumber(viewModel.saleItemsTotal)}".toUpperCase(),
                        style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600, 
                        ),
                        fontSize: 17,
                      ),
                    ),
                  
                  ],
                ),
           
                  
                  
            ])),
          ],
          ),
        ),
      ),
    );
  }
}


Widget _buildCard(context,{
  required String productName,
  required String qty,
  required double amount,
  required VoidCallback onPressed,
}) {
  final ThemeData theme = Theme.of(context);
  return 
  Card(
    elevation: 0,
    color: Colors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10.r),
      side: BorderSide(color: Colors.grey[300]!, width: 1.w),
    ),
    child: Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.md.w, 
        vertical: AppSpacing.md.h,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            text: productName.toUpperCase(), 
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)
          ),
          SizedBox(height: 6.h),
          AppText(
            text:"Qty: $qty".toUpperCase(), 
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)
          ),
          SizedBox(height: 6.h),
          AppText(
            text: "amount: ${formatNumber(amount)}".toUpperCase(),
             style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600
          )),
           SizedBox(height: 6.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                width: 40.w,
                height: 40.h,
                decoration: BoxDecoration(
                  color:Colors.red, // Background color
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  icon: Icon(Icons.delete, color: Colors.grey[100], size: 20.sp),
                  onPressed: onPressed,
                  splashRadius: 20.r, // Optional: reduce ripple effect size
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}




