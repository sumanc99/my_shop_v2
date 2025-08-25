import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:intl/intl.dart';
import 'package:my_shop_v2/data/models/inventory.dart';
import 'package:my_shop_v2/theme/app_theme.dart';
import 'package:my_shop_v2/utils/format_currency.dart';
import 'package:my_shop_v2/utils/format_quantity.dart';
import 'package:my_shop_v2/view_models/inventroy_viewmodel.dart';
import 'package:my_shop_v2/views/widgets/app_text.dart';
import 'package:my_shop_v2/views/widgets/update_inventoryfield_dialog.dart';
import 'package:my_shop_v2/views/widgets/update_item_dialog.dart';
import 'package:provider/provider.dart';


class TapProductOverview extends StatefulWidget {

  final Inventory product;

  const TapProductOverview({
    super.key,
    required this.product,
  });

  @override
  State<TapProductOverview> createState() => _TapProductOverviewState();
}

class _TapProductOverviewState extends State<TapProductOverview> {

double grandTotal(Inventory product){

  final packs = product.packPrice! * product.packCount!;
  final pieces = product.piecePrice! * product.piecesCount!;


  return packs + pieces;
}

void _showUpdateItemDialog(BuildContext context,{
  required String name,
  required String id,
  required String itemLabel,
}) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return UpdateItemDialog(
        itemId: id,
        itemName: name,
        label: itemLabel,
      );
    },
  );
  }

void _showUpdateItemFieldDialog(BuildContext context,{
  required String id,
  required double value,
  required String field,
  required String title,
}) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return UpdateItemFieldDialog(
        itemId: id,
        fieldName: field,
        oldValue: value,
        title: title,
      );
    },
  );
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final viewModel = context.watch<InventroyViewmodel>();
    final product = viewModel.items.firstWhere(
      (p) => p.itemId == widget.product.itemId,
      orElse: () => widget.product, // fallback to snapshot
    );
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
                          child: InkWell(
                            onTap: (){
                              _showUpdateItemDialog(context,
                                id: product.itemId,
                                name: product.itemName,
                                itemLabel: product.label,
                              );
                            },
                            child: AppText(
                              text: "${product.itemName} ${product.label}".toUpperCase(),
                              style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w600, 
                              ),
                              fontSize: 18,
                            ),
                          ),
                        ),
                      
                      ],
                     ),
                    SizedBox(height: AppSpacing.xs.h),
                    // pack count and price
                    Row(
                      children: [
                      Expanded(
                        child: _buildPackCard(
                          theme:theme,
                          price:product.packPrice ?? 0,
                          fieldType: "Packs",
                          total: product.packCount! * product.packPrice!,
                          count: product.packCount!,
                          updatePack: () {
                            _showUpdateItemFieldDialog(
                              context, 
                              id: product.itemId, 
                              value: product.packCount ?? 0, 
                              field: "packcount",
                              title: "pack",
                            );
                          },
                          updatePackprice: (){
                             _showUpdateItemFieldDialog(
                              context, 
                              id: product.itemId, 
                              value: product.packPrice ?? 0, 
                              field: "packprice",
                              title: "packprice",
                            );
                          }
                        )
                      ),
                      ],
                    ),
                    Row(
                      children: [
                      Expanded(
                        child: _buildPackCard(
                          theme:theme,
                          price:product.piecePrice!,
                          fieldType: "Pieces",
                          total:product.piecePrice! * product.piecesCount!,
                          count:product.piecesCount!,
                          updatePiece:() {
                             _showUpdateItemFieldDialog(
                              context, 
                              id: product.itemId, 
                              value: product.piecesCount ?? 0, 
                              field: "piececount",
                              title: "piece",
                            );
                          },
                          updatePiecePrice: (){
                             _showUpdateItemFieldDialog(
                              context, 
                              id: product.itemId, 
                              value: product.piecePrice ?? 0, 
                              field: "piecesprice",
                              title: "pieces price",
                            );
                          }
                        )
                      ),
                      ],
                    ),
                SizedBox(height: AppSpacing.lg.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Flexible(
                      child: AppText(
                        text: "Grand Total: ${formatNumber(grandTotal(product))}".toUpperCase(),
                        style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600, 
                        ),
                        fontSize: 17,
                      ),
                    ),
                  
                  ],
                ),
              // SizedBox(
              //   width: double.infinity,
              //   child:  AppElevatedButton(
              //       text: "Open Pack",
              //         onPressed: ()async{
              //       },
              //     ),
              // ),
                  
                  
                            ])),
          ],
          ),
        ),
      ),
    );
  }
}


Widget _buildPackCard({
  required ThemeData theme, 
  required String fieldType,
  required double count, 
  required double price, 
  required double total,

  VoidCallback? updatePack,
  VoidCallback? updatePackprice,

  VoidCallback? updatePiece,
  VoidCallback? updatePiecePrice,
}) {
  return Card(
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
          InkWell(
            onTap: updatePack ?? updatePiece,
            child: AppText(
              text: "$fieldType: ${formatQuantity(count)}".toUpperCase(), 
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)
            ),
          ),
          SizedBox(height: 14.h),
          InkWell(
            onTap:updatePackprice ?? updatePiecePrice,
            child: AppText(
              text:"price: ${formatNumber(price)}".toUpperCase(), 
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)
            ),
          ),
          SizedBox(height: 14.h),
          AppText(
            text: "total: ${formatNumber(total)}".toUpperCase(),
             style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600
          )),
        ],
      ),
    ),
  );
}
