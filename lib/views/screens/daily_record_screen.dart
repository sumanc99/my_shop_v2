import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_shop_v2/theme/app_theme.dart';
import 'package:my_shop_v2/view_models/inventroy_viewmodel.dart';
import 'package:my_shop_v2/views/widgets/app_bar.dart';
import 'package:my_shop_v2/views/widgets/app_text.dart';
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

 
 @override
  void initState(){
    super.initState();
  }

  @override
  void dispose() {
    
    super.dispose();
  }

  


 



  // void _showInventoryOverview(BuildContext context) {
  //   showDialog(
  //     context: context,
  //     barrierDismissible: false,
  //     builder: (BuildContext context) {
  //       return  TotalInventoryOverview();
  //     },
  //   );
  // }
  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);

    final viewModel = context.watch<InventroyViewmodel>();

    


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
        
            // ✅ shrinkWrap + NeverScrollableScrollPhysics
            ListView.builder(
              itemCount: 4,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return _buildCard(
                  context,
                  itemNameAndLabel: "Name $index",
                );
              },
            ),
          ],
        ),
      ),
    ),
  ),
  floatingActionButton: FloatingActionButton(
    onPressed: () {},
    backgroundColor: theme.primaryColor,
    child: Icon(Icons.account_balance, size: 30.sp),
  ),
);

  }
}

Widget _buildCard(context,{
  required String itemNameAndLabel,
  // required String description,
  // required double qty,
  // required double price,
  // required double discount,
  // required double total,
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
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                text:"SaleId: $itemNameAndLabel".toUpperCase(), 
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  overflow:TextOverflow.ellipsis,
                )
              ),
              AppText(
                text:"Time: $itemNameAndLabel".toUpperCase(), 
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                  overflow:TextOverflow.ellipsis,
                  color: Colors.black54,
                ),
                fontSize: 15,
              ),
              AppText(
                text:"Total: 500,000,000".toUpperCase(), 
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                  overflow:TextOverflow.ellipsis,
                  color: Colors.black54,
                ),
                fontSize: 15,
              ),
            ]
          ),
        ],
      ),
    ),
  );
}

