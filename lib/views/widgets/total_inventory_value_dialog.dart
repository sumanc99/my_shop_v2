import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:intl/intl.dart';
import 'package:my_shop_v2/data/models/inventory.dart';
import 'package:my_shop_v2/theme/app_theme.dart';
import 'package:my_shop_v2/utils/format_currency.dart';
import 'package:my_shop_v2/utils/format_quantity.dart';
import 'package:my_shop_v2/view_models/inventroy_viewmodel.dart';
import 'package:my_shop_v2/views/widgets/app_text.dart';
import 'package:provider/provider.dart';


class TotalInventoryOverview extends StatefulWidget {


  const TotalInventoryOverview({
    super.key,
  });

  @override
  State<TotalInventoryOverview> createState() => _TotalInventoryOverviewState();
}

class _TotalInventoryOverviewState extends State<TotalInventoryOverview> {


double inventoryTotalPacks(List<Inventory> items){

  final totalPackCount = items.fold<double>(0,
    (sum, item) => sum + (item.packCount ?? 0),
  );

  return totalPackCount;
}

double inventoryTotalPieces(List<Inventory> items){

  final totalPiecesCount = items.fold<double>(0,
    (sum, item) => sum + (item.piecesCount ?? 0),
  );

  return totalPiecesCount;
}

double inventoryTotalPiecesValue(List<Inventory> pieces){
  final totalPiecesValue = pieces.fold<double>(
  0,
  (sum, item) {
    final price = item.piecePrice;
    final count = item.piecesCount;
    return sum +  (price! * count!);
  },
  );

  return totalPiecesValue;
}

double inventoryTotalPacksValue(List<Inventory> packs){

 final totalPacksValue = packs.fold<double>(
  0,
  (sum, item) {
    final price = item.packPrice;
    final count = item.packCount;
    return sum +   (price! * count!);
  },
  );

  return totalPacksValue;
}

double grandTotal(List<Inventory> pieces, List<Inventory> packs){

  final totalPiecesValue = inventoryTotalPiecesValue(pieces);
  final totalPacksValue = inventoryTotalPacksValue(packs);
  return totalPiecesValue + totalPacksValue;
}



  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final viewModel = context.watch<InventroyViewmodel>();

    final packs = viewModel.items.where(
      (p) => p.packCount! > 0 && p.packPrice !=0
    ).toList();

    final pieces = viewModel.items.where(
      (p) => p.piecesCount! > 0 && p.piecePrice!=0,
    ).toList();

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
                          child: Center(
                            child: AppText(
                              text: "Inventory Summary".toUpperCase(),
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
                          fieldType: "Packs",
                          total: inventoryTotalPacksValue(packs),
                          count: inventoryTotalPacks(packs),
                        )
                      ),
                      ],
                    ),
                    Row(
                      children: [
                      Expanded(
                        child: _buildPackCard(
                          theme:theme,
                          fieldType: "Pieces",
                          total:inventoryTotalPiecesValue(pieces),
                          count:inventoryTotalPieces(pieces),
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
                        text: "Total Value: ${formatNumber(grandTotal(pieces,packs))}".toUpperCase(),
                        style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600, 
                        ),
                        fontSize: 16,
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


Widget _buildPackCard({
  required ThemeData theme, 
  required String fieldType,
  required double count, 
  required double total,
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
          AppText(
            text: "$fieldType: ${formatQuantity(count)}".toUpperCase(), 
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              
            )
          ),
          SizedBox(height: 14.h),
          AppText(
            text: "value: ${formatNumber(total)}".toUpperCase(),
             style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600
          )),
        ],
      ),
    ),
  );
}
