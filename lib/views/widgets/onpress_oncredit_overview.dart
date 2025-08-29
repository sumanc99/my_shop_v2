import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_shop_v2/data/models/debtors.dart';
// import 'package:intl/intl.dart';
// import 'package:my_shop_v2/data/models/inventory.dart';
import 'package:my_shop_v2/theme/app_theme.dart';
import 'package:my_shop_v2/view_models/inventroy_viewmodel.dart';
import 'package:my_shop_v2/views/widgets/app_elevated_button.dart';
import 'package:my_shop_v2/views/widgets/app_text.dart';
import 'package:my_shop_v2/views/widgets/new_debtor_account_dialog.dart';
import 'package:my_shop_v2/views/widgets/old_debtor_account_dialog.dart';
// import 'package:my_shop_v2/views/widgets/update_inventoryfield_dialog.dart';
// import 'package:my_shop_v2/views/widgets/update_item_dialog.dart';
import 'package:provider/provider.dart';


class OnpressOncreditOverview extends StatefulWidget {

  

  const OnpressOncreditOverview({
    super.key,
  });

  @override
  State<OnpressOncreditOverview> createState() => _OnpressOncreditOverviewState();
}

class _OnpressOncreditOverviewState extends State<OnpressOncreditOverview> {

void _showNewAccountDialog(BuildContext context,) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return const AddNewDebtorDialog ();
      },
    );
  }
void _showOldAccountDialog(BuildContext context,{
  required Debtor debtor,
}) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return OldDebtorDialog (debtor:debtor);
      },
    );
  }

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
                            text: "Existing Accounts".toUpperCase(),
                            style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w600, 
                            ),
                            fontSize: 18,
                          ),
                        ),
                      
                      ],
                     ),
                    SizedBox(height: AppSpacing.xs.h),
                if(viewModel.debtors.isNotEmpty)...[
                  SizedBox(
                    height: 200.h, // give it height for scroll
                    child: ListView.builder(
                      itemCount: viewModel.debtors.length,
                      itemBuilder: (context, index) {
                        final debtor =viewModel.debtors[index];
                        return Row(
                          children: [
                            Expanded(child: InkWell(
                              onTap: (){
                               _showOldAccountDialog(
                                context,
                                debtor: debtor,
                               );
                              },
                              child: _buildCard(context,
                                name: debtor.debtorName,
                                phone: debtor.phone
                              ),
                            )),
                          ],
                        );
                      },
                    ),
                  ),
                ]else ...[

                   Row(
                      children: [
                        Flexible(
                          child: Center(
                            child: AppText(
                              text: "no record found".toUpperCase(),
                              style: theme.textTheme.titleMedium?.copyWith(
                                  color: Colors.black45,
                              ),
                              fontSize: 18,
                            ),
                          ),
                        ),
                      
                      ],
                     ),
                ],
                SizedBox(height: AppSpacing.md.h),
                SizedBox(
                  width: 400.w,
                  child: AppElevatedButton(
                    text: "Open New Account",
                    onPressed: (){
                      _showNewAccountDialog(context);
                    },
                  ),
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
  required String name,
  required String phone,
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
            text:"Name: $name".toUpperCase(), 
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w500,
              overflow:TextOverflow.ellipsis,
            )
          ),
          SizedBox(height: 6.h),
          AppText(
            text:"PHONE: $phone",
             style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w500
          )),
        ],
      ),
    ),
  );
}




