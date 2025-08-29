import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:my_shop_v2/data/models/sale_history.dart';
import 'package:my_shop_v2/theme/app_theme.dart';
import 'package:my_shop_v2/utils/format_currency.dart';
import 'package:my_shop_v2/view_models/inventroy_viewmodel.dart';
import 'package:my_shop_v2/views/widgets/app_bar.dart';
import 'package:my_shop_v2/views/widgets/app_text.dart';
import 'package:provider/provider.dart';

// --- InventoryScreen Widget ---
class SaleHistoryScreen extends StatefulWidget {
  const SaleHistoryScreen({super.key});

  @override
  State<SaleHistoryScreen> createState() => _SaleHistoryScreenState();
}

class _SaleHistoryScreenState extends State<SaleHistoryScreen> {

  String _getDate(DateTime date){

    String formatedValue = DateFormat('dd-MM-yyyy').format(date);

    return formatedValue; 

    
    
  }



@override
void initState() {
  super.initState();
  context.read<InventroyViewmodel>().init();
}

  @override
  void dispose() {
    
    super.dispose();
  }

  


 




  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);

    final viewModel = context.watch<InventroyViewmodel>();

    final List<SaleHistory> salesHistory = viewModel.salesHistory.reversed.toList();


    return Scaffold(
  backgroundColor: theme.scaffoldBackgroundColor,
  appBar: const AppHeader(
    title: 'Sales History',
  ),
  body: SafeArea(
    child: SingleChildScrollView(
      
      child: Padding(
        padding:  EdgeInsets.all(14.r),
        child: Column(
          children: [
            SizedBox(height: AppSpacing.md.h),

            if(salesHistory.isNotEmpty)...[

              ListView.builder(
                itemCount: salesHistory.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  final sales = salesHistory[index];
                  return InkWell(
                    onTap: ()async{
                      //  final shopName = viewModel.shopDetail!.shopName;
                      //  final shopAddress = viewModel.shopDetail!.shopAddress;
                      //  final sales = await viewModel.getSalesById(sale.saleId);
                      //  Navigator.push(
                      //       context,
                      //       MaterialPageRoute(
                      //         builder: (_) => ReceiptScreen(
                      //           sales: sales,
                      //           shopName: shopName,
                      //           shopAddress: shopAddress,
                      //         ),
                      //       ),
                      //   );
                    },
                    child: _buildCard(
                      context,
                      date: _getDate(sales.date) ,
                      total: sales.dateSaleTotal,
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
);

  }
}

Widget _buildCard(context,{
  required String date,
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
                text:"Date: $date", 
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  overflow:TextOverflow.ellipsis,
                )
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

