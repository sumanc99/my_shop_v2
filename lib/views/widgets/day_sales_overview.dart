import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:intl/intl.dart';
import 'package:my_shop_v2/data/models/sales.dart';
import 'package:my_shop_v2/theme/app_theme.dart';
import 'package:my_shop_v2/utils/format_currency.dart';
import 'package:my_shop_v2/views/widgets/app_text.dart';


class DaySalesOverview extends StatefulWidget {

  final List<Sale> sales;

  const DaySalesOverview({
    super.key,
    required this.sales
  });

  @override
  State<DaySalesOverview> createState() => _DaySalesOverviewState();
}

class _DaySalesOverviewState extends State<DaySalesOverview> {


double totalPaidSales(List<Sale> items){

   final sales = items
    .where((item) => item.saleType == 'paid')
    .toList();
  final totalPaidSales = sales.fold<double>(0,
    (sum, item) => sum + (item.totalAmount),
  );

  return totalPaidSales;
}

double totalCreditSales(List<Sale> items){

    final sales = items
    .where((item) => item.saleType == 'credit')
    .toList();
  final totalCreditSales = sales.fold<double>(0,
    (sum, item) => sum + (item.totalAmount),
  );

  return totalCreditSales;
}


int totalPaidSalesCount(List<Sale> items){

   final sales = items
    .where((item) => item.saleType == 'paid')
    .toList();
  
  return sales.length;
}
int totalCreditSalesCount(List<Sale> items){

   final sales = items
    .where((item) => item.saleType == 'credit')
    .toList();
  
  return sales.length;
}


  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
   

  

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
                              text: "Sales Summary".toUpperCase(),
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
                          fieldType: "Paid Sales",
                          total:  totalPaidSales(widget.sales),
                          count: totalPaidSalesCount(widget.sales),
                        )
                      ),
                      ],
                    ),
                    Row(
                      children: [
                      Expanded(
                        child: _buildPackCard(
                          theme:theme,
                          fieldType: "Credit Sales",
                          total:totalCreditSales(widget.sales),
                          count:totalCreditSalesCount(widget.sales),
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
                        text: "Total Value: ${formatNumber(totalPaidSales(widget.sales) + totalCreditSales(widget.sales))}".toUpperCase(),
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
  required int count, 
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
            text: "$fieldType: $count".toUpperCase(), 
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
