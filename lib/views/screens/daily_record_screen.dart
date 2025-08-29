import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:my_shop_v2/data/models/sale_summary.dart';
import 'package:my_shop_v2/data/models/sales.dart';
import 'package:my_shop_v2/theme/app_theme.dart';
import 'package:my_shop_v2/utils/format_currency.dart';
import 'package:my_shop_v2/view_models/inventroy_viewmodel.dart';
import 'package:my_shop_v2/views/screens/receipt.dart';
import 'package:my_shop_v2/views/widgets/app_bar.dart';
import 'package:my_shop_v2/views/widgets/app_text.dart';
import 'package:my_shop_v2/views/widgets/day_sales_overview.dart';
// import 'package:my_shop_v1/utils/format_currency.dart';
// import 'package:my_shop_v1/widgets/inventory_product_card.dart';
// import 'package:my_shop_v1/widgets/inventory_product_overview_dialog.dart';
import 'package:provider/provider.dart';

// --- InventoryScreen Widget ---
class DailyRecordScreen extends StatefulWidget {
  const DailyRecordScreen({super.key});

  @override
  State<DailyRecordScreen> createState() => _DailyRecordScreenState();
}

class _DailyRecordScreenState extends State<DailyRecordScreen> {

 String _getSaleTime(DateTime date){

    String formattedTime = DateFormat('hh:mm:ss a').format(date);

    return formattedTime; // e.g. 08:45 PM

    
    
  }

  // String _getSaleDayNameAndYear(DateTime date){

  //   String formatedValue = DateFormat('EEEE, yyyy').format(date);

  //   return formatedValue; 

    
    
  // }

@override
void initState() {
  super.initState();
  context.read<InventroyViewmodel>().init();
}

  @override
  void dispose() {
    
    super.dispose();
  }

  


 
  void _showSaleOverview(BuildContext context,{
  required List<Sale> sales,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return DaySalesOverview(
          sales: sales,
        );
      },
    );
  }



  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);

    final viewModel = context.watch<InventroyViewmodel>();

    final List<SaleSummary> salesSummary = viewModel.salesSummary.reversed.toList();


    return Scaffold(
  backgroundColor: theme.scaffoldBackgroundColor,
  appBar: const AppHeader(
    title: 'Daily Record',
  ),
  body: SafeArea(
    child: SingleChildScrollView(
      
      child: Padding(
        padding:  EdgeInsets.all(14.r),
        child: Column(
          children: [
            SizedBox(height: AppSpacing.md.h),

            if(salesSummary.isNotEmpty)...[

              ListView.builder(
                itemCount: salesSummary.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  final sale = salesSummary[index];
                  return InkWell(
                    onTap: ()async{
                       final shopName = viewModel.shopDetail!.shopName;
                       final shopAddress = viewModel.shopDetail!.shopAddress;
                       final sales = await viewModel.getSalesById(sale.saleId);
                       Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ReceiptScreen(
                                sales: sales,
                                shopName: shopName,
                                shopAddress: shopAddress,
                              ),
                            ),
                        );
                    },
                    child: _buildCard(
                      context,
                      saleId: sale.saleId,
                      time: _getSaleTime(sale.date),
                      total: sale.totalAmount,
                    ),
                  );
                },
              ),
            ]else ...[
              Center(
                child: AppText(
                  text:"No Record is found".toUpperCase(), 
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                    overflow:TextOverflow.ellipsis,
                    color: Colors.black54,
                  ),
                  fontSize: 15,
                ),
              ),
            ],
          ],
        ),
      ),
    ),
  ),
  floatingActionButton: FloatingActionButton(
    onPressed: () async{
      final sales = await viewModel.getTodaysSalesOverview();

      _showSaleOverview(context,sales: sales);

    },
    backgroundColor: theme.primaryColor,
    child: Icon(Icons.account_balance, size: 30.sp),
  ),
);

  }
}

Widget _buildCard(context,{
  required String saleId,
  required String time,
  required double total,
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
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                text:"Sale ID: $saleId", 
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  overflow:TextOverflow.ellipsis,
                )
              ),
              AppText(
                text:"Time: $time".toUpperCase(), 
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                  overflow:TextOverflow.ellipsis,
                  color: Colors.black54,
                ),
                fontSize: 15,
              ),
              AppText(
                text:"Total: ${formatNumber((total))}".toUpperCase(), 
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                  overflow:TextOverflow.ellipsis,
                  color: Colors.black54,
                ),
                fontSize: 15,
              ),
            ]
          ),
          Icon(
            Icons.arrow_forward_ios,
            color: Colors.grey[600],
            size: 20.sp,
          ),
        ],
      ),
    ),
  );
}

